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
              itemBuilder: (context, index) {
                final item = requests[index];

                return Card(
                  elevation: 0,
                  margin: EdgeInsets.zero,
                  color: scheme.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: scheme.outlineVariant.withValues(alpha: 0.6),
                      width: 0.8,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Submit number and created date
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
                                          : 'Request',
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
                              _dateOnly(item.createdDate),
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ],
                        ),

                        // Keep the divider
                        Divider(
                          height: 26,
                          thickness: 0.8,
                          color: scheme.outlineVariant.withValues(alpha: 0.6),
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

                        // // Collection date
                        // if (item.collectionDate?.isNotEmpty == true) ...[
                        //   const SizedBox(height: 10),
                        //   _infoItem(
                        //     context,
                        //     Icons.event_available_outlined,
                        //     'Collection: ${item.collectionDate!}',
                        //     color: scheme.tertiary,
                        //     bold: true,
                        //   ),
                        // ],
                        // const SizedBox(height: 14),

                        // Divider before request details
                        Divider(
                          height: 0.5,
                          thickness: 0.8,
                          color: scheme.outlineVariant.withValues(alpha: 0.6),
                        ),

                        const SizedBox(height: 12),

                        // Request details
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Icon(
                            //   Icons.description_outlined,
                            //   size: 18,
                            //   color: scheme.primary,
                            // ),
                            // const SizedBox(width: 10),
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: scheme.primaryContainer.withValues(
                                    alpha: 0.25,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: scheme.primaryContainer.withValues(
                                      alpha: 0.6,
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
                            ),
                          ],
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
                  ),
                );
              },
            ),
    );
  }

  Widget _infoItem(
    BuildContext context,
    IconData icon,
    String? value, {
    Color? color,
    bool bold = false,
  }) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(
          icon,
          size: 17,
          color: color ?? scheme.primary.withValues(alpha: 0.8),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value?.isNotEmpty == true ? value! : '-',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: color ?? scheme.onSurface,
              fontWeight: bold ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  String _dateOnly(String? date) {
    if (date == null || date.isEmpty) return '-';

    return date.split(RegExp(r'[T ]')).first;
  }
}
