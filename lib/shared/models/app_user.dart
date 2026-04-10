class AppUser {

  const AppUser({
    required this.id,
    required this.email,
    this.displayName,
    this.avatarUrl,
    this.authProvider,
    this.level = 1,
    this.xp = 0,
    this.totalEscapes = 0,
  });

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      id: map['id'] as String,
      // B17 Fix: profiles table may not always have email (Supabase auth separation)
      email: map['email'] as String? ?? '',
      displayName: map['display_name'] as String?,
      avatarUrl: map['avatar_url'] as String?,
      authProvider: map['auth_provider'] as String?,
      level: map['level'] as int? ?? 1,
      xp: map['xp'] as int? ?? 0,
      totalEscapes: map['total_escapes'] as int? ?? 0,
    );
  }
  final String id;
  final String email;
  final String? displayName;
  final String? avatarUrl;
  final String? authProvider;
  final int level;
  final int xp;
  final int totalEscapes;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'display_name': displayName,
      'avatar_url': avatarUrl,
      'auth_provider': authProvider,
      'level': level,
      'xp': xp,
      'total_escapes': totalEscapes,
    };
  }
}
