class DomainModel {
  final String fqdn;
  final String? status;
  final int? statusCode;
  final String? expiresAt;
  final String? publicationStatus;
  final List<String> hosts;
  final List<String> suggestions;
  final List<String> reasons;

  const DomainModel({
    required this.fqdn,
    this.status,
    this.statusCode,
    this.expiresAt,
    this.publicationStatus,
    this.hosts = const [],
    this.suggestions = const [],
    this.reasons = const [],
  });

  factory DomainModel.fromJson(Map<String, dynamic> json) {
    return DomainModel(
      fqdn: json['fqdn'] as String? ?? '',
      status: json['status'] as String?,
      statusCode: json['status_code'] as int?,
      expiresAt: json['expires-at'] as String?,
      publicationStatus: json['publication-status'] as String?,
      hosts: _parseStringList(json['hosts']),
      suggestions: _parseStringList(json['suggestions']),
      reasons: _parseStringList(json['reasons']),
    );
  }

  static List<String> _parseStringList(dynamic value) {
    if (value == null) return [];
    if (value is List) return value.map((e) => e.toString()).toList();
    return [];
  }
}