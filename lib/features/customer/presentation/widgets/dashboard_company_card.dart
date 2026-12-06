import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../domain/entities/company_entity.dart';

class DashboardCompanyCard extends StatelessWidget {
  final CompanyEntity company;

  const DashboardCompanyCard({super.key, required this.company});

  /// Decodes the base64 logo once, returning null if missing or invalid.
  Uint8List? _decodeLogo() {
    final value = company.companyLogo;
    if (value == null || value.isEmpty) return null;
    try {
      final clean = value.contains(',') ? value.split(',').last : value;
      return base64Decode(clean);
    } catch (_) {
      return null;
    }
  }

  static bool _hasValue(String? v) => v != null && v.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    final details = <_Detail>[
      if (_hasValue(company.address))
        _Detail(Icons.location_on_outlined, company.address!),
      // if (_hasValue(company.phoneNo))
      //   _Detail(Icons.call_outlined, company.phoneNo!),
      if (_hasValue(company.email))
        _Detail(Icons.mail_outline_rounded, company.email!),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _Logo(bytes: _decodeLogo()),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _hasValue(company.companyName)
                      ? company.companyName!
                      : 'Company',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (details.isNotEmpty) ...[
            const SizedBox(height: 8),
            for (final d in details)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(d.icon, size: 18, color: scheme.primary),
                    const SizedBox(width: 8),
                    Expanded(child: Text(d.value, style: text.bodyMedium)),
                  ],
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _Detail {
  final IconData icon;
  final String value;
  const _Detail(this.icon, this.value);
}

class _Logo extends StatelessWidget {
  const _Logo({required this.bytes});

  final Uint8List? bytes;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final fallback = Icon(
      Icons.business_rounded,
      size: 26,
      color: scheme.onPrimaryContainer,
    );

    return Container(
      height: 52,
      width: 52,
      clipBehavior: Clip.antiAlias,
      padding: EdgeInsets.all(bytes == null ? 0 : 4),
      decoration: BoxDecoration(
        color: bytes == null ? scheme.primaryContainer : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: bytes == null ? null : Border.all(color: scheme.outlineVariant),
      ),
      child: bytes == null
          ? fallback
          : Image.memory(
              bytes!,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => fallback,
            ),
    );
  }
}
