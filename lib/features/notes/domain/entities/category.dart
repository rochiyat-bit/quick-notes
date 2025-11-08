import 'package:equatable/equatable.dart';

/// Category domain entity
class Category extends Equatable {
  final String id;
  final String name;
  final String icon;
  final String colorCode;
  final int order;
  final bool isDefault;
  final DateTime createdAt;
  final String? googleDriveId;
  final bool needsSync;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.colorCode,
    required this.order,
    required this.isDefault,
    required this.createdAt,
    this.googleDriveId,
    required this.needsSync,
  });

  /// Create a copy with modifications
  Category copyWith({
    String? id,
    String? name,
    String? icon,
    String? colorCode,
    int? order,
    bool? isDefault,
    DateTime? createdAt,
    String? googleDriveId,
    bool? needsSync,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      colorCode: colorCode ?? this.colorCode,
      order: order ?? this.order,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt ?? this.createdAt,
      googleDriveId: googleDriveId ?? this.googleDriveId,
      needsSync: needsSync ?? this.needsSync,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        icon,
        colorCode,
        order,
        isDefault,
        createdAt,
        googleDriveId,
        needsSync,
      ];
}
