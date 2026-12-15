import 'package:material_ui/material_ui.dart';

import '../constants/chat_colors.dart';
import '../models/message_model.dart';
import '../models/user_profile_model.dart';
import '../services/auth_service.dart';
import '../services/chat_service.dart';
import '../widgets/message_bubble.dart';

/// Тандалган колдонуучу (`peer`) менен жеке (1-on-1) жазышуу бети.
class ChatScreen extends StatefulWidget {
  final UserProfileModel peer;

  const ChatScreen({super.key, required this.peer});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _messageController = TextEditingController();
  final _authService = AuthService();
  final _chatService = ChatService();

  /// Stream `build()` ичинде эмес, `initState()` ичинде 1 жолу гана түзүлөт.
  /// Болбосо `setState()` чакырылган сайын жаңыдан туташып, билдирүү эки жолу көрүнүп калышы мүмкүн.
  late final Stream<List<MessageModel>> _messagesStream;

  bool _isSending = false;
  bool _isMarkingRead = false;

  @override
  void initState() {
    super.initState();
    _messagesStream = _chatService.messagesStream(peerId: widget.peer.id);
    _markUnreadAsRead();
  }

  /// Чатты ачканда же жаңы кат келгенде мага келген каттарды "окулду" деп белгилейт.
  Future<void> _markUnreadAsRead() async {
    if (_isMarkingRead) return;
    _isMarkingRead = true;
    try {
      await _chatService.markMessagesAsRead(peerId: widget.peer.id);
    } catch (error) {
      debugPrint('markMessagesAsRead катасы: $error');
    } finally {
      _isMarkingRead = false;
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty || _isSending) return;

    setState(() => _isSending = true);
    _messageController.clear();

    try {
      await _chatService.sendMessage(
        receiverId: widget.peer.id,
        text: text,
      );
    } catch (error) {
      if (!mounted) return;
      _messageController.text = text;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Билдирүү жөнөтүлгөн жок: $error'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSending = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentUserId = _authService.currentUser?.id ?? '';

    return Scaffold(
      backgroundColor: ChatColors.chatBackground,
      appBar: AppBar(
        backgroundColor: ChatColors.registerButton,
        foregroundColor: Colors.white,
        elevation: 1,
        centerTitle: false,
        title: Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.white.withValues(alpha: 0.22),
              child: Text(
                widget.peer.initials,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.peer.displayName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    widget.peer.email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder<List<MessageModel>>(
                stream: _messagesStream,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: ChatColors.registerButton,
                      ),
                    );
                  }

                  if (snapshot.hasError) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          'Билдирүүлөрдү жүктөөдө ката кетти:\n${snapshot.error}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.redAccent),
                        ),
                      ),
                    );
                  }

                  final messages = snapshot.data ?? [];
                  final hasUnreadForMe = messages.any(
                    (m) => m.receiverId == currentUserId && !m.isRead,
                  );
                  if (hasUnreadForMe) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (mounted) _markUnreadAsRead();
                    });
                  }

                  if (messages.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          '${widget.peer.displayName} менен азырынча билдирүү жок.\nБиринчи болуп салам жазыңыз!',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: ChatColors.textMuted,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    reverse: true,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final message = messages[index];
                      return MessageBubble(
                        message: message,
                        isMe: message.senderId == currentUserId,
                      );
                    },
                  );
                },
              ),
            ),
            _buildMessageInputBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInputBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _messageController,
              style: const TextStyle(color: ChatColors.textDark),
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => _sendMessage(),
              decoration: InputDecoration(
                hintText: 'Билдирүү жазыңыз...',
                hintStyle: const TextStyle(color: ChatColors.textMuted),
                filled: true,
                fillColor: ChatColors.chatBackground,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            radius: 23,
            backgroundColor: ChatColors.registerButton,
            child: IconButton(
              icon: _isSending
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.send_rounded, color: Colors.white),
              onPressed: _isSending ? null : _sendMessage,
            ),
          ),
        ],
      ),
    );
  }
}
