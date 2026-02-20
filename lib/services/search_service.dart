import '../repositories/asset_repository.dart';
import '../repositories/maintenance_task_repository.dart';
import '../repositories/part_repository.dart';
import '../repositories/repair_entry_repository.dart';

enum SearchCategory { all, assets, parts, tasks, repairs }

enum SortOrder { relevance, dateAsc, dateDesc, nameAsc, nameDesc }

class SearchResult {
  SearchResult({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.data,
  });

  final String id;
  final String title;
  final String subtitle;
  final SearchCategory category;
  final dynamic data;
}

class SearchService {
  SearchService({
    AssetRepository? assetRepo,
    PartRepository? partRepo,
    MaintenanceTaskRepository? taskRepo,
    RepairEntryRepository? repairRepo,
  })  : _assetRepo = assetRepo ?? AssetRepository(),
        _partRepo = partRepo ?? PartRepository(),
        _taskRepo = taskRepo ?? MaintenanceTaskRepository(),
        _repairRepo = repairRepo ?? RepairEntryRepository();

  final AssetRepository _assetRepo;
  final PartRepository _partRepo;
  final MaintenanceTaskRepository _taskRepo;
  final RepairEntryRepository _repairRepo;

  Future<List<SearchResult>> search(
    String query, {
    SearchCategory category = SearchCategory.all,
    SortOrder sortOrder = SortOrder.relevance,
  }) async {
    if (query.isEmpty) return [];

    final results = <SearchResult>[];
    final lowerQuery = query.toLowerCase();

    if (category == SearchCategory.all || category == SearchCategory.assets) {
      final assets = await _assetRepo.getAll();
      results.addAll(assets
          .where((a) =>
              a.name.toLowerCase().contains(lowerQuery) ||
              a.type.toLowerCase().contains(lowerQuery))
          .map((a) => SearchResult(
                id: a.id,
                title: a.name,
                subtitle: '${a.type} - ${a.status}',
                category: SearchCategory.assets,
                data: a,
              )));
    }

    if (category == SearchCategory.all || category == SearchCategory.parts) {
      final parts = await _partRepo.getAll();
      results.addAll(parts
          .where((p) =>
              p.name.toLowerCase().contains(lowerQuery) ||
              (p.sku?.toLowerCase().contains(lowerQuery) ?? false))
          .map((p) => SearchResult(
                id: p.id,
                title: p.name,
                subtitle: 'SKU: ${p.sku ?? 'N/A'} - Qty: ${p.quantity}',
                category: SearchCategory.parts,
                data: p,
              )));
    }

    if (category == SearchCategory.all || category == SearchCategory.tasks) {
      final tasks = await _taskRepo.getAll();
      results.addAll(tasks
          .where((t) =>
              t.type.toLowerCase().contains(lowerQuery) ||
              (t.description?.toLowerCase().contains(lowerQuery) ?? false))
          .map((t) => SearchResult(
                id: t.id,
                title: t.type,
                subtitle: '${t.status} - ${t.priority ?? 'Normal'}',
                category: SearchCategory.tasks,
                data: t,
              )));
    }

    if (category == SearchCategory.all || category == SearchCategory.repairs) {
      final repairs = await _repairRepo.getAll();
      results.addAll(repairs
          .where((r) => r.description.toLowerCase().contains(lowerQuery))
          .map((r) => SearchResult(
                id: r.id,
                title: 'Repair - ${r.status}',
                subtitle: r.description,
                category: SearchCategory.repairs,
                data: r,
              )));
    }

    return _sortResults(results, sortOrder);
  }

  List<SearchResult> _sortResults(
      List<SearchResult> results, SortOrder sortOrder) {
    switch (sortOrder) {
      case SortOrder.nameAsc:
        results.sort((a, b) => a.title.compareTo(b.title));
        break;
      case SortOrder.nameDesc:
        results.sort((a, b) => b.title.compareTo(a.title));
        break;
      case SortOrder.dateAsc:
      case SortOrder.dateDesc:
      case SortOrder.relevance:
        break;
    }
    return results;
  }
}
