import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/advanced_features_provider.dart';
import '../../services/export_import_service.dart';

class DataManagementScreen extends ConsumerStatefulWidget {
  const DataManagementScreen({super.key});

  @override
  ConsumerState<DataManagementScreen> createState() => _DataManagementScreenState();
}

class _DataManagementScreenState extends ConsumerState<DataManagementScreen> {
  bool _isExporting = false;
  bool _isImporting = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Management'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Export Data',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildExportSection(),
          const SizedBox(height: 32),
          const Text(
            'Import Data',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _buildImportSection(),
        ],
      ),
    );
  }

  Widget _buildExportSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildExportButton('Export Assets', ExportEntity.assets),
            _buildExportButton('Export Parts', ExportEntity.parts),
            _buildExportButton('Export Tasks', ExportEntity.tasks),
            _buildExportButton('Export Repairs', ExportEntity.repairs),
            _buildExportButton('Export All Data', ExportEntity.all),
          ],
        ),
      ),
    );
  }

  Widget _buildExportButton(String label, ExportEntity entity) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ElevatedButton.icon(
        onPressed: _isExporting ? null : () => _exportData(entity),
        icon: const Icon(Icons.download),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 48),
        ),
      ),
    );
  }

  Widget _buildImportSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildImportButton('Import Assets', ExportEntity.assets),
            _buildImportButton('Import Parts', ExportEntity.parts),
            _buildImportButton('Import Tasks', ExportEntity.tasks),
            _buildImportButton('Import Repairs', ExportEntity.repairs),
            const SizedBox(height: 16),
            const Text(
              'Note: Importing will add data to existing records',
              style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImportButton(String label, ExportEntity entity) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: ElevatedButton.icon(
        onPressed: _isImporting ? null : () => _importData(entity),
        icon: const Icon(Icons.upload),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 48),
        ),
      ),
    );
  }

  Future<void> _exportData(ExportEntity entity) async {
    setState(() => _isExporting = true);

    try {
      final service = ref.read(exportImportServiceProvider);
      
      final format = await _showFormatDialog();
      if (format == null) {
        setState(() => _isExporting = false);
        return;
      }

      final path = format == 'csv'
          ? await service.exportToCsv(entity)
          : await service.exportToJson(entity);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Exported successfully to: $path'),
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Export failed: $e')),
        );
      }
    } finally {
      setState(() => _isExporting = false);
    }
  }

  Future<void> _importData(ExportEntity entity) async {
    setState(() => _isImporting = true);

    try {
      final service = ref.read(exportImportServiceProvider);
      final filePath = await service.pickFile();

      if (filePath == null) {
        setState(() => _isImporting = false);
        return;
      }

      if (filePath.endsWith('.csv')) {
        await service.importFromCsv(filePath, entity);
      } else {
        await service.importFromJson(filePath, entity);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Import successful')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Import failed: $e')),
        );
      }
    } finally {
      setState(() => _isImporting = false);
    }
  }

  Future<String?> _showFormatDialog() async {
    return showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export Format'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.table_chart),
              title: const Text('CSV'),
              onTap: () => Navigator.pop(context, 'csv'),
            ),
            ListTile(
              leading: const Icon(Icons.code),
              title: const Text('JSON'),
              onTap: () => Navigator.pop(context, 'json'),
            ),
          ],
        ),
      ),
    );
  }
}
