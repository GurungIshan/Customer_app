import 'package:flutter/material.dart';
import 'package:mero_din_app/features/customer/domain/entities/kmc_gps/vehicle_history_entity.dart';

class VehicleDetailDialog extends StatelessWidget {
  final VehicleHistoryEntity data;

  const VehicleDetailDialog({
    super.key,
    required this.data,
  });

  Widget _detail(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(value.isEmpty ? '-' : value),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(data.vehicleName ?? 'Vehicle Details'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _detail('Vehicle ID', '${data.vehicleId ?? '-'}'),
            _detail('Trip Date', data.tripDate ?? ''),
            _detail('Departure', data.departure ?? ''),
            _detail('Arrival', data.arrival ?? ''),
            _detail('Driver', data.driverName ?? ''),
            _detail(
              'Area',
              data.areaCodeName.join(', '),
            ),
            _detail('Status', '${data.status ?? '-'}'),
            _detail(
              'Collection Type',
              '${data.collectionType ?? '-'}',
            ),
            _detail('IMEI', data.imei ?? ''),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}