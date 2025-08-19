class HistoryItem {
  final String imagePath;
  final String status;
  final String brand;
  final String description;

  HistoryItem({
    required this.imagePath,
    required this.status,
    required this.brand,
    required this.description,
  });

  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return HistoryItem(
      imagePath: json['imagePath'],
      status: json['status'],
      brand: json['brand'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'imagePath': imagePath,
      'status': status,
      'brand': brand,
      'description': description,
    };
  }
}
