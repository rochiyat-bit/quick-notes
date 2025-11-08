import 'package:equatable/equatable.dart';

/// User domain entity
class User extends Equatable {
  final String id;
  final String email;
  final String displayName;
  final String? photoUrl;
  final String? googleId;
  final String? accessToken;
  final String? refreshToken;
  final DateTime? tokenExpiry;
  final bool isSignedIn;
  final DateTime? lastSyncAt;
  final DateTime signedInAt;

  const User({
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

  /// Create a copy with modifications
  User copyWith({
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
    return User(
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
