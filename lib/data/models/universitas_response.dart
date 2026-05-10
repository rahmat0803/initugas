class UniversitasResponse {
  final String name;
  final List<String> domains;
  final List<String> webPages;
  final String country;
  final String alphaTwoCode;
  final String? stateProvince;

  UniversitasResponse({
    required this.name,
    required this.domains,
    required this.webPages,
    required this.country,
    required this.alphaTwoCode,
    this.stateProvince,
  });

  factory UniversitasResponse.fromJson(Map<String, dynamic> json) {
    return UniversitasResponse(
      name: json['name'] as String,
      domains: List<String>.from(json['domains']),
      webPages: List<String>.from(json['web_pages']),
      country: json['country'] as String,
      alphaTwoCode: json['alpha_two_code'] as String,
      stateProvince: json['state-province'] as String?,
    );
  }
}
