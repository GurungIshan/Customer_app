import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/waste_request_entity.dart';

@RoutePage()
class CustomerWasteRequestListPage extends StatelessWidget {
  final List<WasteRequestEntity> requests;

  const CustomerWasteRequestListPage({super.key, required this.requests});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: scheme.surfaceContainer,
      appBar: AppBar(
        title: const Text('My Waste Collection Requests'),
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
      ),
      body: requests.isEmpty
          ? const Center(child: Text('No collection requests found'))
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 24),
              itemCount: requests.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  _RequestCard(item: requests[index]),
            ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  const _RequestCard({required this.item});

  final WasteRequestEntity item;

  static bool _hasValue(String? v) => v != null && v.trim().isNotEmpty;

  static String _dateOnly(String? date) {
    if (date == null || date.isEmpty) return '-';

    return date.split(RegExp(r'[T ]')).first;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 18),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Submit number pill and created date
          Row(
            children: [
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _hasValue(item.submitNo) ? item.submitNo! : 'Request',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.labelLarge?.copyWith(
                      color: scheme.onPrimaryContainer,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Spacer(),
              Icon(
                Icons.calendar_today_outlined,
                size: 14,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 5),
              Text(
                _dateOnly(item.createdDate),
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Customer name
          Text(
            _hasValue(item.fullName) ? item.fullName! : '-',
            style: text.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: scheme.onSurface,
            ),
          ),

          const SizedBox(height: 14),

          // Card number and contact
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _InfoTile(
                  icon: Icons.credit_card_rounded,
                  label: 'Card No',
                  value: item.cardNo,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _InfoTile(
                  icon: Icons.phone_outlined,
                  label: 'Contact',
                  value: item.contactNo,
                ),
              ),
            ],
          ),

          // Email
          if (_hasValue(item.email)) ...[
            const SizedBox(height: 12),
            _InfoTile(
              icon: Icons.mail_outline_rounded,
              label: 'Email',
              value: item.email,
            ),
          ],

          // // Collection date
          // if (item.collectionDate?.isNotEmpty == true) ...[
          //   const SizedBox(height: 12),
          //   _InfoTile(
          //     icon: Icons.event_available_outlined,
          //     label: 'Collection',
          //     value: item.collectionDate,
          //   ),
          // ],
          const SizedBox(height: 18),
          Divider(
            height: 1,
            thickness: 1,
            color: scheme.outlineVariant.withValues(alpha: 0.6),
          ),
          const SizedBox(height: 14),

          // Request details
          Row(
            children: [
              Icon(
                Icons.description_outlined,
                size: 20,
                color: scheme.onSurfaceVariant,
              ),
              const SizedBox(width: 10),
              Text(
                'Request Details',
                style: text.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: scheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            _hasValue(item.statement) ? item.statement! : '-',
            style: text.bodyLarge?.copyWith(
              height: 1.4,
              color: scheme.onSurfaceVariant,
            ),
          ),

          // map implementation:
          // const SizedBox(height: 12),
          // Row(
          //   children: [
          //     Icon(Icons.location_on_outlined),
          //     const SizedBox(width: 6),
          //     Text('Location'),
          //   ],
          // ),
          // Text('Latitude: ${item.latitude ?? '-'}'),
          // Text('Longitude: ${item.longitude ?? '-'}'),
          // Add a map preview here using the coordinates.
        ],
      ),
    );
  }
}

/// Round icon + small label + value.
class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Row(
      children: [
        Container(
          height: 38,
          width: 38,
          decoration: BoxDecoration(
            color: scheme.surfaceContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: scheme.onSurfaceVariant),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
              Text(
                value?.isNotEmpty == true ? value! : '-',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
