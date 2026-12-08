import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/vehicle_history_entity.dart';

import 'vehicle_detail_dialog.dart';

class VehicleHistoryList extends StatelessWidget {
  final List<VehicleHistoryEntity> data;

  const VehicleHistoryList({super.key, required this.data});

  String _formatTime(String? time) {
    if (time == null || time.isEmpty) return '';

    try {
      return DateFormat('hh:mm a').format(DateFormat('HH:mm:ss').parse(time));
    } catch (_) {
      return time;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(8),
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Veh No.',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: Text(
                  'Date',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: Text(
                  'Time',
                  textAlign: TextAlign.end,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),

        if (data.isEmpty)
          Container(
            margin: const EdgeInsets.only(top: 10),
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text('No data found', textAlign: TextAlign.center),
          ),

        ...data.map(
          (item) => GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => VehicleDetailDialog(data: item),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  Expanded(child: Text(item.vehicleName ?? '')),
                  Expanded(child: Text(item.tripDate ?? 'No Date')),
                  Expanded(
                    child: Text(
                      _formatTime(item.departure),
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
