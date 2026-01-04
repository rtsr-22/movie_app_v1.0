class TvDetails {
  final List<TvCreator> createdBy;

  TvDetails({required this.createdBy});

  factory TvDetails.fromJson(Map<String, dynamic> json) {
    return TvDetails(
      createdBy: (json['created_by'] as List? ?? [])
          .map((e) => TvCreator.fromJson(e))
          .toList(),
    );
  }
}

class TvCreator {
  final String name;

  TvCreator({required this.name});

  factory TvCreator.fromJson(Map<String, dynamic> json) {
    return TvCreator(name: json['name'] ?? '');
  }
}
