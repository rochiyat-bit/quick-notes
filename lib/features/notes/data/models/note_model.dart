import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/note.dart';

part 'note_model.g.dart';

@HiveType(typeId: 0)
class NoteModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String content;

  @HiveField(3)
  final String categoryId;

  @HiveField(4)
  final List<String> tags;

  @HiveField(5)
  final String colorCode;

  @HiveField(6)
  final bool isPinned;

  @HiveField(7)
  final bool isFavorite;

  @HiveField(8)
  final bool isArchived;

  @HiveField(9)
  final bool isDeleted;

  @HiveField(10)
  final DateTime createdAt;

  @HiveField(11)
  final DateTime updatedAt;

  @HiveField(12)
  final DateTime? deletedAt;

  @HiveField(13)
  final String inputMethod; // 'text' or 'voice'

  @HiveField(14)
  final int version;

  @HiveField(15)
  final String? googleDriveId;

  @HiveField(16)
  final bool needsSync;

  @HiveField(17)
  final String? lastSyncHash;

  @HiveField(18)
  final DateTime? lastSyncAt;

  const NoteModel({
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

  /// Convert to domain entity
  Note toEntity() {
    return Note(
      id: id,
      title: title,
      content: content,
      categoryId: categoryId,
      tags: tags,
      colorCode: colorCode,
      isPinned: isPinned,
      isFavorite: isFavorite,
      isArchived: isArchived,
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAt: updatedAt,
      deletedAt: deletedAt,
      inputMethod: inputMethod,
      version: version,
      googleDriveId: googleDriveId,
      needsSync: needsSync,
      lastSyncHash: lastSyncHash,
      lastSyncAt: lastSyncAt,
    );
  }

  /// Create from domain entity
  factory NoteModel.fromEntity(Note note) {
    return NoteModel(
      id: note.id,
      title: note.title,
      content: note.content,
      categoryId: note.categoryId,
      tags: note.tags,
      colorCode: note.colorCode,
      isPinned: note.isPinned,
      isFavorite: note.isFavorite,
      isArchived: note.isArchived,
      isDeleted: note.isDeleted,
      createdAt: note.createdAt,
      updatedAt: note.updatedAt,
      deletedAt: note.deletedAt,
      inputMethod: note.inputMethod,
      version: note.version,
      googleDriveId: note.googleDriveId,
      needsSync: note.needsSync,
      lastSyncHash: note.lastSyncHash,
      lastSyncAt: note.lastSyncAt,
    );
  }

  /// Convert to JSON (for Google Drive sync)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'categoryId': categoryId,
      'tags': tags,
      'colorCode': colorCode,
      'isPinned': isPinned,
      'isFavorite': isFavorite,
      'isArchived': isArchived,
      'isDeleted': isDeleted,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'deletedAt': deletedAt?.toIso8601String(),
      'inputMethod': inputMethod,
      'version': version,
      'googleDriveId': googleDriveId,
      'needsSync': needsSync,
      'lastSyncHash': lastSyncHash,
      'lastSyncAt': lastSyncAt?.toIso8601String(),
    };
  }

  /// Create from JSON (for Google Drive sync)
  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      id: json['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      categoryId: json['categoryId'] as String,
      tags: List<String>.from(json['tags'] as List),
      colorCode: json['colorCode'] as String,
      isPinned: json['isPinned'] as bool,
      isFavorite: json['isFavorite'] as bool,
      isArchived: json['isArchived'] as bool,
      isDeleted: json['isDeleted'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      deletedAt: json['deletedAt'] != null
          ? DateTime.parse(json['deletedAt'] as String)
          : null,
      inputMethod: json['inputMethod'] as String,
      version: json['version'] as int,
      googleDriveId: json['googleDriveId'] as String?,
      needsSync: json['needsSync'] as bool,
      lastSyncHash: json['lastSyncHash'] as String?,
      lastSyncAt: json['lastSyncAt'] != null
          ? DateTime.parse(json['lastSyncAt'] as String)
          : null,
    );
  }

  /// Copy with modifications
  NoteModel copyWith({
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
    return NoteModel(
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
