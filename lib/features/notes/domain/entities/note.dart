import 'package:equatable/equatable.dart';

/// Note domain entity
class Note extends Equatable {
  final String id;
  final String title;
  final String content;
  final String categoryId;
  final List<String> tags;
  final String colorCode;
  final bool isPinned;
  final bool isFavorite;
  final bool isArchived;
  final bool isDeleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final String inputMethod;
  final int version;
  final String? googleDriveId;
  final bool needsSync;
  final String? lastSyncHash;
  final DateTime? lastSyncAt;

  const Note({
    required this.id,
    required this.title,
    required this.content,
    required this.categoryId,
    required this.tags,
    required this.colorCode,
    required this.isPinned,
    required this.isFavorite,
    required this.isArchived,
    required this.isDeleted,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.inputMethod,
    required this.version,
    this.googleDriveId,
    required this.needsSync,
    this.lastSyncHash,
    this.lastSyncAt,
  });

  /// Create a copy with modifications
  Note copyWith({
    String? id,
    String? title,
    String? content,
    String? categoryId,
    List<String>? tags,
    String? colorCode,
    bool? isPinned,
    bool? isFavorite,
    bool? isArchived,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    String? inputMethod,
    int? version,
    String? googleDriveId,
    bool? needsSync,
    String? lastSyncHash,
    DateTime? lastSyncAt,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      categoryId: categoryId ?? this.categoryId,
      tags: tags ?? this.tags,
      colorCode: colorCode ?? this.colorCode,
      isPinned: isPinned ?? this.isPinned,
      isFavorite: isFavorite ?? this.isFavorite,
      isArchived: isArchived ?? this.isArchived,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      inputMethod: inputMethod ?? this.inputMethod,
      version: version ?? this.version,
      googleDriveId: googleDriveId ?? this.googleDriveId,
      needsSync: needsSync ?? this.needsSync,
      lastSyncHash: lastSyncHash ?? this.lastSyncHash,
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        title,
        content,
        categoryId,
        tags,
        colorCode,
        isPinned,
        isFavorite,
        isArchived,
        isDeleted,
        createdAt,
        updatedAt,
        deletedAt,
        inputMethod,
        version,
        googleDriveId,
        needsSync,
        lastSyncHash,
        lastSyncAt,
      ];
}
