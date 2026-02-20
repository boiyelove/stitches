import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/report_models.dart';
import '../../providers/advanced_features_provider.dart';
import '../../services/export_import_service.dart';

class AdvancedReportsScreen extends ConsumerStatefulWidget {
  const AdvancedReportsScreen({super.key});

  @override
  ConsumerState<AdvancedReportsScreen> createState() => _AdvancedReportsScreenState();
}

class _AdvancedReportsScreenState extends ConsumerState<AdvancedReportsScreen> {
  DateTime? _startDate;
  DateTime? _endDate;
  ReportType _selectedType = ReportType.maintenance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Reports'),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: _exportReport,
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilters(),
          Expanded(child: _buildReportContent()),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<ReportType>(
              initialValue: _selectedType,
              decoration: const InputDecoration(labelText: 'Report Type'),
              items: ReportType.values.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(type.name.toUpperCase()),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) setState(() => _selectedType = value);
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ListTile(
                    title: Text(_startDate?.toString().split(' ')[0] ?? 'Start Date'),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: _startDate ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime.now(),
                      );
                      if (date != null) setState(() => _startDate = date);
                    },
                  ),
                ),
                Expanded(
                  child: ListTile(
                    title: Text(_endDate?.toString().split(' ')[0] ?? 'End Date'),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        initialDate: _endDate ?? DateTime.now(),
                        firstDate: DateTime(2020),
                        lastDate: DateTime.now(),
                      );
                      if (date != null) setState(() => _endDate = date);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReportContent() {
    final filter = ReportFilter(startDate: _startDate, endDate: _endDate);

    switch (_selectedType) {
      case ReportType.maintenance:
        return _buildMaintenanceReport(filter);
      case ReportType.inventory:
        return _buildInventoryReport();
      case ReportType.repairs:
        return _buildRepairsReport(filter);
      case ReportType.assets:
        return _buildAssetsReport();
      case ReportType.custom:
        return const Center(child: Text('Custom reports coming soon'));
    }
  }

  Widget _buildMaintenanceReport(ReportFilter filter) {
    final summary = ref.watch(maintenanceSummaryProvider(filter));
    
    return summary.when(
      data: (data) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSummaryCard('Total Tasks', data['total'].toString()),
          _buildSummaryCard('Completed', data['completed'].toString()),
          _buildSummaryCard('Overdue', data['overdue'].toString()),
          _buildSummaryCard('Pending', data['pending'].toString()),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('Error: $e')),
    );
  }

  Widget _buildInventoryReport() {
    final summary = ref.watch(inventorySummaryProvider);
    
    return summary.when(
      data: (data) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSummaryCard('Total Parts', data['totalParts'].toString()),
          _buildSummaryCard('Low Stock', data['lowStock'].toString()),
          _buildSummaryCard('Total Value', '\$${data['totalValue']}'),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('Error: $e')),
    );
  }

  Widget _buildRepairsReport(ReportFilter filter) {
    final summary = ref.watch(repairsSummaryProvider(filter));
    
    return summary.when(
      data: (data) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSummaryCard('Total Repairs', data['total'].toString()),
          _buildSummaryCard('Completed', data['completed'].toString()),
          _buildSummaryCard('In Progress', data['inProgress'].toString()),
          _buildSummaryCard('Total Cost', '\$${data['totalCost']}'),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('Error: $e')),
    );
  }

  Widget _buildAssetsReport() {
    final summary = ref.watch(assetsSummaryProvider);
    
    return summary.when(
      data: (data) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSummaryCard('Total Assets', data['total'].toString()),
          _buildSummaryCard('Active', data['active'].toString()),
          _buildSummaryCard('In Maintenance', data['maintenance'].toString()),
          _buildSummaryCard('Retired', data['retired'].toString()),
        ],
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Center(child: Text('Error: $e')),
    );
  }

  Widget _buildSummaryCard(String title, String value) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Future<void> _exportReport() async {
    final service = ref.read(exportImportServiceProvider);
    
    try {
      final format = await showDialog<ExportFormat>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Export Format'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('CSV'),
                onTap: () => Navigator.pop(context, ExportFormat.csv),
              ),
              ListTile(
                title: const Text('JSON'),
                onTap: () => Navigator.pop(context, ExportFormat.json),
              ),
            ],
          ),
        ),
      );

      if (format == null) return;

      final entity = _getExportEntity();
      final path = format == ExportFormat.csv
          ? await service.exportToCsv(entity)
          : await service.exportToJson(entity);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Exported to: $path')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Export failed: $e')),
        );
      }
    }
  }

  ExportEntity _getExportEntity() {
    switch (_selectedType) {
      case ReportType.maintenance:
        return ExportEntity.tasks;
      case ReportType.inventory:
        return ExportEntity.parts;
      case ReportType.repairs:
        return ExportEntity.repairs;
      case ReportType.assets:
        return ExportEntity.assets;
      case ReportType.custom:
        return ExportEntity.all;
    }
  }
}
