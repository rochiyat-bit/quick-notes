import 'package:hive/hive.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';

part 'user_model.g.dart';

@HiveType(typeId: 2)
class UserModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String email;

  @HiveField(2)
  final String displayName;

  @HiveField(3)
  final String? photoUrl;

  @HiveField(4)
  final String? googleId;

  @HiveField(5)
  final String? accessToken;

  @HiveField(6)
  final String? refreshToken;

  @HiveField(7)
  final DateTime? tokenExpiry;

  @HiveField(8)
  final bool isSignedIn;

  @HiveField(9)
  final DateTime? lastSyncAt;

  @HiveField(10)
  final DateTime signedInAt;

  const UserModel({
    required this.id,
    required this.email,
    required this.displayName,
    this.photoUrl,
    this.googleId,
    this.accessToken,
    this.refreshToken,
    this.tokenExpiry,
    required this.isSignedIn,
    this.lastSyncAt,
    required this.signedInAt,
  });

  /// Convert to domain entity
  User toEntity() {
    return User(
      id: id,
      email: email,
      displayName: displayName,
      photoUrl: photoUrl,
      googleId: googleId,
      accessToken: accessToken,
      refreshToken: refreshToken,
      tokenExpiry: tokenExpiry,
      isSignedIn: isSignedIn,
      lastSyncAt: lastSyncAt,
      signedInAt: signedInAt,
    );
  }

  /// Create from domain entity
  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      email: user.email,
      displayName: user.displayName,
      photoUrl: user.photoUrl,
      googleId: user.googleId,
      accessToken: user.accessToken,
      refreshToken: user.refreshToken,
      tokenExpiry: user.tokenExpiry,
      isSignedIn: user.isSignedIn,
      lastSyncAt: user.lastSyncAt,
      signedInAt: user.signedInAt,
    );
  }

  /// Copy with modifications
  UserModel copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoUrl,
    String? googleId,
    String? accessToken,
    String? refreshToken,
    DateTime? tokenExpiry,
    bool? isSignedIn,
    DateTime? lastSyncAt,
    DateTime? signedInAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      googleId: googleId ?? this.googleId,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      tokenExpiry: tokenExpiry ?? this.tokenExpiry,
      isSignedIn: isSignedIn ?? this.isSignedIn,
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
      signedInAt: signedInAt ?? this.signedInAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        displayName,
        photoUrl,
        googleId,
        accessToken,
        refreshToken,
        tokenExpiry,
        isSignedIn,
        lastSyncAt,
        signedInAt,
      ];
}
