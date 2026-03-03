class PaginationResponse<T> {
  final List<T> content;
  final int pageNumber;
  final int pageSize;
  final int totalElements;
  final int totalPages;
  final bool last;

  PaginationResponse({
    required this.content,
    required this.pageNumber,
    required this.pageSize,
    required this.totalElements,
    required this.totalPages,
    required this.last,
  });

  factory PaginationResponse.fromJson(
      Map<String, dynamic> json,
      T Function(Object?) fromJsonT,
      ) {
    return PaginationResponse<T>(
      content: List<T>.from((json['content'] ?? []).map((item) => fromJsonT(item))),
      pageNumber: json['pageNumber'] ?? 0,
      pageSize: json['pageSize'] ?? 0,
      totalElements: json['totalElements'] ?? 0,
      totalPages: json['totalPages'] ?? 0,
      last: json['last'] ?? true,
    );
  }

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) {
    return {
      'content': content.map((item) => toJsonT(item)).toList(),
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'totalElements': totalElements,
      'totalPages': totalPages,
      'last': last,
    };
  }

  bool get hasNext => !last;
  bool get hasPrevious => pageNumber > 0;
  int get currentPage => pageNumber + 1;

  PaginationResponse<T> copyWith({
    List<T>? content,
    int? pageNumber,
    int? pageSize,
    int? totalElements,
    int? totalPages,
    bool? last,
  }) {
    return PaginationResponse<T>(
      content: content ?? this.content,
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
      totalElements: totalElements ?? this.totalElements,
      totalPages: totalPages ?? this.totalPages,
      last: last ?? this.last,
    );
  }

  @override
  String toString() {
    return 'PaginationResponse(page: $currentPage/$totalPages, size: $pageSize, total: $totalElements)';
  }
}