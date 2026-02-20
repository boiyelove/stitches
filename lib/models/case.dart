enum CaseStatus { pending, active, inProgress, resolved, closed }

enum LegalCategory { familyLaw, immigration, housing, employment, criminal, civil }

class Case {
  final String id;
  final String title;
  final String description;
  final LegalCategory category;
  final CaseStatus status;
  final String clientId;
  final String? lawyerId;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final List<String> documentIds;

  const Case({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.status,
    required this.clientId,
    this.lawyerId,
    required this.createdAt,
    this.updatedAt,
    this.documentIds = const [],
  });

  Case copyWith({
    String? id,
    String? title,
    String? description,
    LegalCategory? category,
    CaseStatus? status,
    String? clientId,
    String? lawyerId,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<String>? documentIds,
  }) {
    return Case(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      status: status ?? this.status,
      clientId: clientId ?? this.clientId,
      lawyerId: lawyerId ?? this.lawyerId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      documentIds: documentIds ?? this.documentIds,
    );
  }
}

