/// Жеке (1-on-1) чаттагы бир билдирүүнүн модели.
class MessageModel {
  final String id;

  /// Эки колдонуучунун ортосундагы уникалдуу чат бөлмөсүнүн идентификатору.
  final String roomId;

  /// Билдирүүнү жөнөткөн колдонуучунун ID'си.
  final String senderId;

  /// Билдирүүнү кабыл алуучу колдонуучунун ID'си.
  final String receiverId;

  /// Жөнөтүүчүнүн email дареги.
  final String senderEmail;

  /// Билдирүүнүн тексти.
  final String text;

  /// Жөнөтүлгөн убакыт.
  final DateTime createdAt;

  /// Кабыл алуучу билдирүүнү ачып окуганын билдирет (false = 1 галочка, true = 2 галочка).
  final bool isRead;

  const MessageModel({
    required this.id,
    required this.roomId,
    required this.senderId,
    required this.receiverId,
    required this.senderEmail,
    required this.text,
    required this.createdAt,
    this.isRead = false,
  });

  /// Эки колдонуучунун ID'синен дайыма бирдей `room_id` түзөт
  /// (ким биринчи жазбасын, экөө бир бөлмөдө болот).
  static String buildRoomId(String userA, String userB) {
    final ids = [userA, userB]..sort();
    return '${ids[0]}_${ids[1]}';
  }

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      id: map['id'].toString(),
      roomId: (map['room_id'] ?? '') as String,
      senderId: (map['sender_id'] ?? '') as String,
      receiverId: (map['receiver_id'] ?? '') as String,
      senderEmail: (map['sender_email'] ?? 'Белгисиз') as String,
      text: (map['text'] ?? '') as String,
      createdAt:
          DateTime.tryParse((map['created_at'] ?? '').toString())?.toLocal() ??
          DateTime.now(),
      isRead: map['is_read'] == true,
    );
  }

  Map<String, dynamic> toInsertMap() {
    return {
      'room_id': roomId,
      'sender_id': senderId,
      'receiver_id': receiverId,
      'sender_email': senderEmail,
      'text': text,
      'is_read': isRead,
    };
  }
}
