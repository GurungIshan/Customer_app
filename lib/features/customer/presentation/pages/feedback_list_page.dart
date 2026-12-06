import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/customer_feedback_entity.dart';

@RoutePage()
class CustomerFeedbackListPage extends StatelessWidget {
  final List<CustomerFeedbackEntity> feedback;

  const CustomerFeedbackListPage({super.key, required this.feedback});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      // Tinted background so the white cards stand out
      backgroundColor: scheme.surfaceContainerHigh,
      appBar: AppBar(
        title: const Text('My Feedback'),
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
      ),
      body: feedback.isEmpty
          ? const Center(child: Text('No feedback records found'))
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
              itemCount: feedback.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = feedback[index];

                return Card(
                  // Soft shadow + stronger border to lift the card
                  elevation: 1.5,
                  shadowColor: Colors.black.withValues(alpha: 0.12),
                  surfaceTintColor: Colors.transparent,
                  margin: EdgeInsets.zero,
                  color: scheme.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: scheme.outlineVariant, width: 1),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Submit number and date
                        Row(
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.receipt_long_outlined,
                                    size: 18,
                                    color: scheme.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      item.submitNo?.isNotEmpty == true
                                          ? item.submitNo!
                                          : 'Feedback',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelLarge
                                          ?.copyWith(
                                            color: scheme.primary,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.2,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.calendar_today_outlined,
                              size: 13,
                              color: scheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              item.createdDate ?? '-',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ],
                        ),

                        // Divider under the header
                        Divider(
                          height: 26,
                          thickness: 0.8,
                          color: scheme.outlineVariant,
                        ),

                        // Customer name
                        Text(
                          item.fullName?.isNotEmpty == true
                              ? item.fullName!
                              : '-',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: scheme.onSurface,
                              ),
                        ),

                        const SizedBox(height: 12),

                        // Card number and contact
                        Row(
                          children: [
                            Expanded(
                              child: _infoItem(
                                context,
                                Icons.credit_card_outlined,
                                item.cardNo,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _infoItem(
                                context,
                                Icons.phone_outlined,
                                item.contactNo,
                              ),
                            ),
                          ],
                        ),

                        // Email
                        if (item.email?.isNotEmpty == true) ...[
                          const SizedBox(height: 10),
                          _infoItem(context, Icons.email_outlined, item.email),
                        ],

                        const SizedBox(height: 14),
                        Divider(
                          height: 1,
                          thickness: 0.8,
                          color: scheme.outlineVariant,
                        ),
                        const SizedBox(height: 12),

                        // Feedback details
                        Text(
                          'Feedback Details',
                          style: Theme.of(context).textTheme.labelLarge
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: scheme.primary,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: scheme.surfaceContainer,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: scheme.outlineVariant.withValues(
                                alpha: 0.7,
                              ),
                            ),
                          ),
                          child: Text(
                            item.statement?.isNotEmpty == true
                                ? item.statement!
                                : '-',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  height: 1.4,
                                  color: scheme.onSurface,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _infoItem(BuildContext context, IconData icon, String? value) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(icon, size: 17, color: scheme.primary.withValues(alpha: 0.8)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value?.isNotEmpty == true ? value! : '-',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: scheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
