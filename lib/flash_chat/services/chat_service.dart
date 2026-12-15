import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/message_model.dart';
import '../models/user_profile_model.dart';

/// Supabase аркылуу колдонуучулар тизмесин жана 1-on-1 чат билдирүүлөрүн
/// реалдуу убакытта (Realtime) башкаруучу сервис.
class ChatService {
  static const String _profilesTable = 'profiles';
  static const String _messagesTable = 'messages';
  final SupabaseClient _client;

  ChatService({SupabaseClient? client})
    : _client = client ?? Supabase.instance.client;

  /// Катталган башка бардык колдонуучулардын тизмесин реалдуу убакытта алат
  /// (өзүбүздүн аккаунтту тизмеден чыгарып салат).
  Stream<List<UserProfileModel>> usersStream() {
    final myId = _client.auth.currentUser?.id ?? '';

    return _client
        .from(_profilesTable)
        .stream(primaryKey: ['id'])
        .order('display_name', ascending: true)
        .map(
          (rows) => rows
              .map(UserProfileModel.fromMap)
              .where((profile) => profile.id != myId)
              .toList(),
        );
  }

  /// Тандалган колдонуучу (`peerId`) менен болгон жеке чаттын билдирүүлөрүн
  /// реалдуу убакытта (Realtime) алат.
  /// Бир эле `id` эки жолу көрүнүп калбашы үчүн кайталанмалардан тазалайт.
  Stream<List<MessageModel>> messagesStream({required String peerId}) {
    final myId = _client.auth.currentUser?.id ?? '';
    final roomId = MessageModel.buildRoomId(myId, peerId);

    return _client
        .from(_messagesTable)
        .stream(primaryKey: ['id'])
        .eq('room_id', roomId)
        .order('created_at', ascending: false)
        .map((rows) {
          final seenIds = <String>{};
          final uniqueMessages = <MessageModel>[];
          for (final row in rows) {
            final message = MessageModel.fromMap(row);
            if (seenIds.add(message.id)) {
              uniqueMessages.add(message);
            }
          }
          return uniqueMessages;
        });
  }

  /// Тандалган колдонуучуга (`receiverId`) жаңы билдирүү жөнөтөт.
  Future<void> sendMessage({
    required String receiverId,
    required String text,
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final user = _client.auth.currentUser;
    if (user == null) {
      throw StateError('Билдирүү жөнөтүү үчүн системага кириңиз.');
    }

    final roomId = MessageModel.buildRoomId(user.id, receiverId);

    final message = MessageModel(
      id: '',
      roomId: roomId,
      senderId: user.id,
      receiverId: receiverId,
      senderEmail: user.email ?? 'Колдонуучу',
      text: trimmed,
      createdAt: DateTime.now(),
    );

    await _client.from(_messagesTable).insert(message.toInsertMap());
  }

  /// Бул чаттагы мага келген жана али окула элек билдирүүлөрдү
  /// "окулду" (`is_read = true`) деп белгилейт (2 галочка үчүн).
  Future<void> markMessagesAsRead({required String peerId}) async {
    final myId = _client.auth.currentUser?.id;
    if (myId == null) return;

    final roomId = MessageModel.buildRoomId(myId, peerId);

    await _client
        .from(_messagesTable)
        .update({'is_read': true})
        .eq('room_id', roomId)
        .eq('receiver_id', myId)
        .eq('is_read', false);
  }
}
