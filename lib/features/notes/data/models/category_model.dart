import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/category.dart';

part 'category_model.g.dart';

@HiveType(typeId: 1)
class CategoryModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String icon;

  @HiveField(3)
  final String colorCode;

  @HiveField(4)
  final int order;

  @HiveField(5)
  final bool isDefault;

  @HiveField(6)
  final DateTime createdAt;

  @HiveField(7)
  final String? googleDriveId;

  @HiveField(8)
  final bool needsSync;

  const CategoryModel({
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

  /// Convert to domain entity
  Category toEntity() {
    return Category(
      id: id,
      name: name,
      icon: icon,
      colorCode: colorCode,
      order: order,
      isDefault: isDefault,
      createdAt: createdAt,
      googleDriveId: googleDriveId,
      needsSync: needsSync,
    );
  }

  /// Create from domain entity
  factory CategoryModel.fromEntity(Category category) {
    return CategoryModel(
      id: category.id,
      name: category.name,
      icon: category.icon,
      colorCode: category.colorCode,
      order: category.order,
      isDefault: category.isDefault,
      createdAt: category.createdAt,
      googleDriveId: category.googleDriveId,
      needsSync: category.needsSync,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'colorCode': colorCode,
      'order': order,
      'isDefault': isDefault,
      'createdAt': createdAt.toIso8601String(),
      'googleDriveId': googleDriveId,
      'needsSync': needsSync,
    };
  }

  /// Create from JSON
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
      colorCode: json['colorCode'] as String,
      order: json['order'] as int,
      isDefault: json['isDefault'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      googleDriveId: json['googleDriveId'] as String?,
      needsSync: json['needsSync'] as bool,
    );
  }

  /// Copy with modifications
  CategoryModel copyWith({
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
    return CategoryModel(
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
