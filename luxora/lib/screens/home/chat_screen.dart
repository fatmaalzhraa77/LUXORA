import 'package:flutter/material.dart';
import '../../core/auth_storage.dart';
import '../../widgets/app_background.dart';
import '../../core/app_colors.dart';
import '../../services/api_service.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final ApiService _apiService = ApiService();

  List<Map<String, dynamic>> messages = [];
  bool isTyping = false;
  bool _isLoadingHistory = false;

  Future<void> _loadMessages() async {
    setState(() => _isLoadingHistory = true);
    try {
      final token = await AuthStorage.getToken();
      if (token == null || token.isEmpty) {
        if (!mounted) return;
        setState(() => _isLoadingHistory = false);
        print('Chat history load skipped: token not available yet.');
        return;
      }

      final response = await _apiService.getChatHistory();
      if (!mounted) {
        return;
      }

      if (!response.isSuccess) {
        setState(() => _isLoadingHistory = false);
        print(
          'Chat history failed: status=${response.statusCode}, message=${response.message}',
        );
        if ((response.message ?? '').isNotEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(response.message!)),
          );
        }
        return;
      }

      final loaded = (response.data ?? [])
          .map(
            (item) => {
              'text': item.message,
              'isMe': !item.isBot,
            },
          )
          .toList();
      setState(() {
        messages = loaded;
        _isLoadingHistory = false;
      });
      _scrollToBottom();
    } catch (e) {
      if (!mounted) return;
      setState(() => _isLoadingHistory = false);
      print('Chat history exception: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> sendMessage() async {
    if (_controller.text.trim().isEmpty) return;
    final messageText = _controller.text.trim();

    final userMsg = {
      "text": messageText,
      "isMe": true
    };

    setState(() {
      messages.add(userMsg);
      isTyping = true;
    });

    _controller.clear();
    _scrollToBottom();
    try {
      final token = await AuthStorage.getToken();
      if (token == null || token.isEmpty) {
        if (!mounted) return;
        setState(() => isTyping = false);
        print('Chat send skipped: token not available yet.');
        return;
      }

      final response = await _apiService.sendMessage(messageText);
      if (!mounted) {
        return;
      }

      if (!response.isSuccess || response.data == null) {
        setState(() => isTyping = false);
        print(
          'Chat send failed: status=${response.statusCode}, message=${response.message}',
        );
        if ((response.message ?? '').isNotEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(response.message!)),
          );
        }
        return;
      }

      final botMessage = response.data!['bot_message'];
      setState(() {
        isTyping = false;
        if (botMessage != null) {
          messages.add({
            'text': botMessage.message,
            'isMe': false,
          });
        }
      });
      _scrollToBottom();
    } catch (e) {
      if (!mounted) return;
      setState(() => isTyping = false);
      print('Chat send exception: $e');
    }
  }

  /// ✅ Scroll لآخر رسالة
  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(
          _scrollController.position.maxScrollExtent,
        );
      }
    });
  }

  Widget buildMessage(Map msg) {
    bool isMe = msg["isMe"];
    final theme = Theme.of(context);

    return Align(
      alignment:
          isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin:
            const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isMe
              ? (theme.brightness == Brightness.light
                  ? AppColors.primary // 🔥 أزرق في اللايت
                  : theme.colorScheme.primary)
              : theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          msg["text"],
          style: TextStyle(
            color: isMe
                ? theme.colorScheme.onPrimary
                : theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  /// ✅ dots typing indicator
  Widget typingIndicator() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _dot(0),
            const SizedBox(width: 4),
            _dot(200),
            const SizedBox(width: 4),
            _dot(400),
          ],
        ),
      ),
    );
  }

  Widget _dot(int delay) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.3, end: 1),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      onEnd: () {
        Future.delayed(Duration(milliseconds: delay), () {
          if (mounted) setState(() {});
        });
      },
      builder: (context, value, child) {
        final theme = Theme.of(context);
        return Opacity(
          opacity: value,
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurfaceVariant,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBackground(
      child: SafeArea(
        child: Column(
          children: [

            /// 🔝 TOP BAR
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 10),
              child: Stack(
                alignment: Alignment.center,
                children: [

                  const Text(
                    "Chat Assistant",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Text(
                        "<",
                        style: theme.textTheme.headlineSmall
                            ?.copyWith(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color:
                              theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ),

                  const Align(
                    alignment: Alignment.centerRight,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundImage:
                          AssetImage('assets/images/bot.png'),
                    ),
                  ),
                ],
              ),
            ),

            /// 💬 MESSAGES
            Expanded(
              child: _isLoadingHistory
                  ? const Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    )
                  : ListView.builder(
                      controller: _scrollController,
                      itemCount: messages.length + (isTyping ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index < messages.length) {
                          return buildMessage(messages[index]);
                        } else {
                          return typingIndicator();
                        }
                      },
                    ),
            ),

            /// ✏️ INPUT
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 6),
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(25),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {},
                  ),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      onSubmitted: (_) => sendMessage(),
                      decoration: const InputDecoration(
                        hintText: "Type message...",
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: sendMessage,
                    child: CircleAvatar(
                      radius: 18,
                      backgroundColor: AppColors.primary,
                      child: const Icon(
                        Icons.send,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}