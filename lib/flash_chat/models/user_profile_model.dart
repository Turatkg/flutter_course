/// Supabase `profiles` таблицасында сакталуучу колдонуучунун модели.
/// Чаттар тизмесинде башка катталган колдонуучуларды көрсөтүү үчүн колдонулат.
class UserProfileModel {
  final String id;
  final String email;
  final String displayName;

  const UserProfileModel({
    required this.id,
    required this.email,
    required this.displayName,
  });

  /// Аватар тегерекчесине көрсөтүлө турган баш тамга (мисалы: "А" же "T").
  String get initials {
    final source = displayName.trim().isNotEmpty ? displayName.trim() : email;
    return source.isNotEmpty ? source[0].toUpperCase() : '?';
  }

  factory UserProfileModel.fromMap(Map<String, dynamic> map) {
    final email = (map['email'] ?? '') as String;
    final rawName = (map['display_name'] ?? '').toString().trim();
    return UserProfileModel(
      id: (map['id'] ?? '').toString(),
      email: email,
      displayName: rawName.isNotEmpty ? rawName : email.split('@').first,
    );
  }
}
