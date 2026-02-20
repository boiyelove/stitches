import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../providers/asset_provider.dart';

class MachineDetails1 extends ConsumerWidget {
  const MachineDetails1({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final assetId = ModalRoute.of(context)?.settings.arguments as String?;

    if (assetId == null) {
      return Scaffold(
        backgroundColor: const Color(0xFF111418),
        body: Center(
          child: Text(
            'No asset selected',
            style: GoogleFonts.inter(color: Colors.white70),
          ),
        ),
      );
    }

    final assetAsync = ref.watch(assetDetailProvider(assetId));

    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      body: assetAsync.when(
        data: (asset) {
          if (asset == null) {
            return Center(
              child: Text(
                'Asset not found',
                style: GoogleFonts.inter(color: Colors.white70),
              ),
            );
          }

          return Column(
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(16, 44, 16, 8),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    Expanded(
                      child: Text(
                        asset.name,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    IconButton(
                      onPressed: () =>
                          Navigator.pushNamed(context, '/schedule'),
                      icon: const Icon(Icons.schedule, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildInfoCard('Basic Information', [
                        _buildInfoRow('Type', asset.type),
                        _buildInfoRow('Status', asset.status),
                        if (asset.serialNumber != null)
                          _buildInfoRow('Serial Number', asset.serialNumber!),
                        if (asset.manufacturer != null)
                          _buildInfoRow('Manufacturer', asset.manufacturer!),
                        if (asset.model != null)
                          _buildInfoRow('Model', asset.model!),
                        if (asset.location != null)
                          _buildInfoRow('Location', asset.location!),
                        if (asset.department != null)
                          _buildInfoRow('Department', asset.department!),
                      ]),
                      const SizedBox(height: 16),
                      _buildInfoCard('Dates', [
                        if (asset.purchaseDate != null)
                          _buildInfoRow(
                            'Purchase Date',
                            _formatDate(asset.purchaseDate!),
                          ),
                        if (asset.warrantyExpiration != null)
                          _buildInfoRow(
                            'Warranty Expiration',
                            _formatDate(asset.warrantyExpiration!),
                          ),
                        if (asset.createdAt != null)
                          _buildInfoRow(
                            'Created',
                            _formatDate(asset.createdAt!),
                          ),
                      ]),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text(
            'Error: $error',
            style: GoogleFonts.inter(color: Colors.red),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, List<Widget> children) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2127),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: GoogleFonts.inter(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
