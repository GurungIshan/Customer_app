import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/injection_container.dart';
import '../bloc/customer_dashboard_bloc.dart';
import '../bloc/customer_dashboard_event.dart';
import '../bloc/customer_dashboard_state.dart';
import '../widgets/dashboard_company_card.dart';
import '../widgets/dashboard_notice_section.dart';
import '../widgets/dashboard_feedback_section.dart';
import '../widgets/dashboard_waste_request_section.dart';
import '../widgets/customer_dashboard_drawer.dart';

const _seed = Color(0xFF2E7D32);

@RoutePage()
class CustomerDashboardPage extends StatelessWidget {
  const CustomerDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          sl<CustomerDashboardBloc>()..add(LoadCustomerDashboardEvent()),
      // Material 3 colour scheme generated from the brand green, so every
      // widget below picks up consistent colours without hard-coding.
      child: Theme(
        data: Theme.of(context).copyWith(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: _seed),
        ),
        child: const _CustomerDashboardView(),
      ),
    );
  }
}

class _CustomerDashboardView extends StatelessWidget {
  const _CustomerDashboardView();

  // ---------------------------------------------------------------- actions

  Future<void> _refresh(BuildContext context) async {
    final bloc = context.read<CustomerDashboardBloc>();
    bloc.add(RefreshCustomerDashboardEvent());
    // Keep the spinner alive until the bloc finishes, instead of
    // dismissing it instantly.
    try {
      await bloc.stream
          .firstWhere((s) => s is! CustomerDashboardLoading)
          .timeout(const Duration(seconds: 10));
    } on TimeoutException {
      // Ignore; the spinner just closes.
    }
  }

  // ------------------------------------------------------------------ build

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: scheme.surfaceContainerLowest,
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: false,
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        elevation: 0,
      ),
      drawer: BlocBuilder<CustomerDashboardBloc, CustomerDashboardState>(
        builder: (context, state) {
          if (state is CustomerDashboardLoaded) {
            final data = state.dashboardData;
            return CustomerDashboardDrawer(
              companyName: data.company.companyName ?? 'Company',
              companyAddress: data.company.address ?? '',
              companyPhone: data.company.phoneNo ?? '',
              customerName: data.customer.fullName,
              cardNo: data.customer.cardNo,
            );
          }
          return const Drawer(
            child: Center(child: CircularProgressIndicator()),
          );
        },
      ),
      body: BlocBuilder<CustomerDashboardBloc, CustomerDashboardState>(
        // While refreshing, keep showing the current content rather than
        // swapping the whole screen for a spinner.
        buildWhen: (prev, curr) =>
            !(prev is CustomerDashboardLoaded &&
                curr is CustomerDashboardLoading),
        builder: (context, state) {
          if (state is CustomerDashboardLoading ||
              state is CustomerDashboardInitial) {
            return const _DashboardSkeleton();
          }

          if (state is CustomerDashboardFailure) {
            return _ErrorView(
              message: state.message,
              onRetry: () => context.read<CustomerDashboardBloc>().add(
                LoadCustomerDashboardEvent(),
              ),
            );
          }

          if (state is CustomerDashboardLoaded) {
            final data = state.dashboardData;

            return RefreshIndicator(
              onRefresh: () => _refresh(context),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                children: [
                  _WelcomeHeader(
                    name: data.customer.fullName,
                    cardNo: '${data.customer.cardNo}',
                    ward: '${data.customer.ward}',
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // _QuickActions(
                        //   onRequestPickup: () => _navigate(context, 1),
                        //   onFeedback: () => _navigate(context, 2),
                        //   onNotices: () => _navigate(context, 3),
                        // ),
                        // const SizedBox(height: 20),
                        DashboardCompanyCard(company: data.company),
                        const SizedBox(height: 20),
                        DashboardNoticeSection(notices: data.notices),
                        const SizedBox(height: 20),
                        DashboardWasteRequestSection(
                          requests: data.wasteRequests,
                          onSeeAll: () {
                            final customerRequests = data.wasteRequests
                                .where(
                                  (item) => item.cardNo == data.customer.cardNo,
                                )
                                .toList();

                            context.router.push(
                              CustomerWasteRequestListRoute(
                                requests: customerRequests,
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 20),

                        DashboardFeedbackSection(
                          feedback: data.feedback,
                          onSeeAll: () {
                            final customerFeedback = data.feedback
                                .where(
                                  (item) => item.cardNo == data.customer.cardNo,
                                )
                                .toList();

                            context.router.push(
                              CustomerFeedbackListRoute(
                                feedback: customerFeedback,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

// ============================================================ welcome header

class _WelcomeHeader extends StatelessWidget {
  const _WelcomeHeader({
    required this.name,
    required this.cardNo,
    required this.ward,
  });

  final String name;
  final String cardNo;
  final String ward;

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning';
    if (h < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String get _initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    final first = parts.first[0];
    final last = parts.length > 1 ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    // The header sits flush under the app bar and rounds its bottom edge,
    // so the two read as one continuous surface.
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: scheme.onPrimary,
            child: Text(
              _initials,
              style: text.titleMedium?.copyWith(
                color: scheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _greeting,
                  style: text.bodyMedium?.copyWith(
                    color: scheme.onPrimary.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.titleLarge?.copyWith(
                    color: scheme.onPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _InfoChip(icon: Icons.badge_outlined, label: '$cardNo'),
                    _InfoChip(icon: Icons.location_on_outlined, label: '$ward'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: onPrimary.withOpacity(0.16),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: onPrimary),
          const SizedBox(width: 5),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: onPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
// ======================================================== loading and errors

class _DashboardSkeleton extends StatelessWidget {
  const _DashboardSkeleton();

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHigh;

    Widget block(double height) => Container(
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
    );

    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        block(110),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: block(92)),
            const SizedBox(width: 12),
            Expanded(child: block(92)),
            const SizedBox(width: 12),
            Expanded(child: block(92)),
          ],
        ),
        const SizedBox(height: 20),
        block(140),
        const SizedBox(height: 20),
        block(180),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: scheme.errorContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.cloud_off_rounded,
                size: 36,
                color: scheme.onErrorContainer,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "Couldn't load your dashboard",
              style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
