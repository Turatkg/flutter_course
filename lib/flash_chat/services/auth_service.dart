import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase Auth (катталуу, кирүү, чыгуу) жана колдонуучу профилин сактоо сервиси.
class AuthService {
  static const String _profilesTable = 'profiles';
  final SupabaseClient _client;

  AuthService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  /// Учурда системага кирген колдонуучу.
  User? get currentUser => _client.auth.currentUser;

  /// Колдонуучу системага киргенби же жокпу текшерет.
  bool get isLoggedIn => currentUser != null;

  /// Жаңы колдонуучуну каттайт жана профилин `profiles` таблицасына сактайт.
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    String? displayName,
  }) async {
    final trimmedEmail = email.trim();
    final name = (displayName != null && displayName.trim().isNotEmpty)
        ? displayName.trim()
        : trimmedEmail.split('@').first;

    final response = await _client.auth.signUp(
      email: trimmedEmail,
      password: password.trim(),
      data: {'display_name': name},
    );

    // Эгер дароо сессия ачылса, профилди `profiles` таблицасына сактайбыз
    if (response.session != null && response.user != null) {
      await ensureProfile(displayName: name);
    }

    return response;
  }

  /// Мурда катталган колдонуучуну киргизет жана профили бар экенин камсыздайт.
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signInWithPassword(
      email: email.trim(),
      password: password.trim(),
    );

    if (response.user != null) {
      await ensureProfile();
    }

    return response;
  }

  /// Кирген колдонуучунун профили `profiles` таблицасында бар болушун камсыздайт
  /// (башка колдонуучулар тизмеден көрө алышы үчүн).
  Future<void> ensureProfile({String? displayName}) async {
    final user = _client.auth.currentUser;
    if (user == null) return;

    final email = user.email ?? '';
    final metadataName = (user.userMetadata?['display_name'] ?? '')
        .toString()
        .trim();
    final resolvedName = (displayName != null && displayName.trim().isNotEmpty)
        ? displayName.trim()
        : (metadataName.isNotEmpty ? metadataName : email.split('@').first);

    try {
      await _client.from(_profilesTable).upsert({
        'id': user.id,
        'email': email,
        'display_name': resolvedName,
      });
    } catch (_) {
      // Эгер `profiles` таблицасы али түзүлө элек болсо, кирүү процессин токтотпойт;
      // колдонуучу тизме бетинде так эскертүүнү көрөт.
    }
  }

  /// Системадан чыгуу.
  Future<void> signOut() {
    return _client.auth.signOut();
  }

  /// Supabase Auth каталарын кыргызча түшүнүктүү текстке айландырат.
  String readableError(Object error) {
    if (error is AuthException) {
      final msg = error.message.toLowerCase();
      if (msg.contains('invalid login credentials')) {
        return 'Email же сырсөз туура эмес.';
      }
      if (msg.contains('user already registered')) {
        return 'Бул email мурда катталган. Кирүү (Login) бетин колдонуңуз.';
      }
      if (msg.contains('email not confirmed')) {
        return 'Email дарегиңизди тастыктаңыз (почтаңызды текшериңиз).';
      }
      if (msg.contains('password')) {
        return 'Сырсөз кеминде 6 белгиден турушу керек.';
      }
      return error.message;
    }
    return 'Ката кетти: $error';
  }
}
