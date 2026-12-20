import 'package:flutter/material.dart';
import '../chat_models.dart';
import '../mock_chat_gateway.dart';
import '../widgets/chat_input.dart';
import '../widgets/chat_message_bubble.dart';
import '../widgets/confirmation_card.dart';
import '../widgets/typing_indicator.dart';

/// A self-contained view. Inject [gateway] when the AI-agent interface is ready.
/// Does not access Gemini, Drift, notifications, or other team members' files.
class ChatScreen extends StatefulWidget {
  final ChatGateway? gateway;

  const ChatScreen({super.key, this.gateway});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  static const _background = Color(0xFF0B1120);
  static const _panel = Color(0xFF121D30);
  static const _border = Color(0xFF26354E);

  final _inputController = TextEditingController();
  final _scrollController = ScrollController();
  late ChatGateway _gateway;
  late final List<ChatMessage> _messages;
  bool _busy = false;
  bool _acting = false;
  String? _failedInput;
  int _nextId = 0;

  String _id() => 'chat-${++_nextId}';

  @override
  void initState() {
    super.initState();
    _gateway = widget.gateway ?? MockChatGateway();
    _messages = [
      ChatMessage(
        id: _id(),
        text: 'Hey there! 👋 I’m your Weekwise academic assistant. '
            'Tell me about an upcoming quiz, exam, lecture or deadline, '
            'and I’ll help you organize it.',
        role: ChatRole.assistant,
        sentAt: DateTime.now(),
      ),
    ];
  }

  @override
  void didUpdateWidget(covariant ChatScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.gateway != oldWidget.gateway) {
      _gateway = widget.gateway ?? MockChatGateway();
    }
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 310),
        curve: Curves.easeOutCubic,
      );
    });
  }

  void _append(ChatMessage message) {
    setState(() => _messages.add(message));
    _scrollToEnd();
  }

  Future<void> _sendText({String? suggestion, bool showUser = true}) async {
    if (_busy || _acting) return;
    final text = (suggestion ?? _inputController.text).trim();
    if (text.isEmpty) return;
    if (suggestion == null) _inputController.clear();
    setState(() {
      _busy = true;
      _failedInput = null;
      if (showUser) {
        _messages.add(ChatMessage(
          id: _id(),
          text: text,
          role: ChatRole.user,
          sentAt: DateTime.now(),
        ));
      }
    });
    _scrollToEnd();
    try {
      final response = await _gateway.sendMessage(text);
      if (!mounted) return;
      _append(ChatMessage(
        id: _id(),
        text: response.message,
        role: ChatRole.assistant,
        sentAt: DateTime.now(),
        proposedAction: response.action,
      ));
    } catch (_) {
      if (!mounted) return;
      setState(() => _failedInput = text);
      _append(ChatMessage(
        id: _id(),
        text: 'I couldn’t process that request. Please try again. '
            'Your message was not lost.',
        role: ChatRole.assistant,
        sentAt: DateTime.now(),
        isError: true,
      ));
    } finally {
      if (mounted) {
        setState(() => _busy = false);
        _scrollToEnd();
      }
    }
  }

  Future<void> _resolveAction(AcademicAction action, bool confirm) async {
    if (_busy || _acting || action.status != ActionStatus.pending) return;
    setState(() => _acting = true);
    try {
      final result = confirm
          ? await _gateway.confirmAction(action)
          : await _gateway.cancelAction(action);
      if (!mounted) return;
      final updated = action.withStatus(
          confirm ? ActionStatus.confirmed : ActionStatus.cancelled);
      setState(() {
        for (var i = 0; i < _messages.length; i++) {
          if (_messages[i].proposedAction?.id == action.id) {
            _messages[i] = _messages[i].withAction(updated);
            break;
          }
        }
        _messages.add(ChatMessage(
          id: _id(),
          text: result,
          role: ChatRole.assistant,
          sentAt: DateTime.now(),
        ));
      });
      _scrollToEnd();
    } catch (_) {
      if (!mounted) return;
      _append(ChatMessage(
        id: _id(),
        text: 'That action could not be completed. '
            'Please retry using the buttons above.',
        role: ChatRole.assistant,
        sentAt: DateTime.now(),
        isError: true,
      ));
    } finally {
      if (mounted) setState(() => _acting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final spacious = constraints.maxWidth >= 980;
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1330),
                child: Padding(
                  padding: EdgeInsets.all(spacious ? 23 : 0),
                  child: Row(
                    children: [
                      if (spacious) ...[
                        SizedBox(width: 258, child: _buildSidebar()),
                        const SizedBox(width: 18),
                      ],
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: _panel,
                            border: Border.all(color: _border),
                            borderRadius:
                                BorderRadius.circular(spacious ? 22 : 0),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            children: [
                              _buildHeader(),
                              Expanded(child: _buildMessages()),
                              ChatInput(
                                controller: _inputController,
                                isBusy: _busy || _acting,
                                onSend: _sendText,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      decoration: BoxDecoration(
        color: _panel,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(22),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 37,
                width: 37,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [
                    Color(0xFF566EF1),
                    Color(0xFF60D4BA),
                  ]),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.auto_awesome, color: Colors.white),
              ),
              const SizedBox(width: 10),
              const Text('weekwise',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.7,
                  )),
            ],
          ),
          const SizedBox(height: 40),
          const Text('YOUR WORKSPACE',
              style: TextStyle(
                  color: Color(0xFF7F91B1),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.8)),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
                color: const Color(0xFF293254),
                borderRadius: BorderRadius.circular(13)),
            child: const Row(children: [
              Icon(Icons.chat_bubble_rounded,
                  size: 18, color: Color(0xFF9FAFFC)),
              SizedBox(width: 11),
              Text('AI Assistant',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w600)),
            ]),
          ),
          const SizedBox(height: 34),
          const Text('QUICK START',
              style: TextStyle(
                  color: Color(0xFF7F91B1),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.8)),
          const SizedBox(height: 15),
          _sidebarSuggestion(
              'OS quiz next Monday at 11 PM', Icons.school_outlined),
          _sidebarSuggestion(
              'ML assignment tomorrow at 8 PM', Icons.assignment_outlined),
          _sidebarSuggestion('simulate error', Icons.bug_report_outlined),
          const Spacer(),
          const Divider(color: _border),
          const SizedBox(height: 10),
          const Row(children: [
            Icon(Icons.shield_outlined, size: 17, color: Color(0xFF77DBC1)),
            SizedBox(width: 9),
            Expanded(
              child: Text('Approval required for changes',
                  style: TextStyle(
                      fontSize: 11, color: Color(0xFF9DACC3), height: 1.5)),
            ),
          ]),
        ],
      ),
    );
  }

  Widget _sidebarSuggestion(String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: TextButton.icon(
        onPressed: _busy || _acting ? null : () => _sendText(suggestion: text),
        icon: Icon(icon, color: const Color(0xFF8F9EB8), size: 16),
        label: Text(text,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12)),
        style: TextButton.styleFrom(
          alignment: Alignment.centerLeft,
          foregroundColor: const Color(0xFFBDCAE2),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 16),
      decoration: const BoxDecoration(
        color: Color(0xFF152139),
        border: Border(bottom: BorderSide(color: _border)),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: const Color(0xFF25413F),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(Icons.auto_awesome_rounded,
                color: Color(0xFF7CE0C1), size: 24),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Weekwise Assistant',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white)),
                SizedBox(height: 2),
                Text('Your academic copilot',
                    style: TextStyle(color: Color(0xFF99ABC7), fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(
              color: const Color(0xFF233D3E),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.circle, size: 8, color: Color(0xFF70E4BD)),
              SizedBox(width: 7),
              Text('DEMO',
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF9DEBD1),
                      letterSpacing: 1.1)),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _buildMessages() {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(17, 19, 17, 24),
      itemCount: 1 +
          (_messages.length == 1 ? 1 : 0) +
          _messages.length +
          (_busy ? 1 : 0) +
          (_failedInput != null ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == 0) {
          return const Padding(
            padding: EdgeInsets.only(bottom: 17),
            child: Column(children: [
              Icon(Icons.auto_awesome_rounded,
                  color: Color(0xFF84DCC7), size: 29),
              SizedBox(height: 7),
              Text('Make room for what matters.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFF2F5FD),
                  )),
              SizedBox(height: 6),
              Text('Turn natural-language plans into organized events.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Color(0xFF92A1BA))),
            ]),
          );
        }
        var offset = index - 1;
        if (_messages.length == 1) {
          if (offset == 1) return _buildQuickSuggestions();
          if (offset > 1) offset--;
        }
        if (offset < _messages.length) {
          final message = _messages[offset];
          return Column(
            key: ValueKey(message.id),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ChatMessageBubble(message: message),
              if (message.proposedAction != null)
                ConfirmationCard(
                  action: message.proposedAction!,
                  isBusy: _acting || _busy,
                  onConfirm: () =>
                      _resolveAction(message.proposedAction!, true),
                  onCancel: () =>
                      _resolveAction(message.proposedAction!, false),
                ),
            ],
          );
        }
        offset -= _messages.length;
        if (_busy && offset == 0) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: TypingIndicator(),
          );
        }
        if (_busy) offset--;
        if (_failedInput != null && offset == 0) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(41, 4, 0, 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                key: const Key('retry_message_button'),
                onPressed: _busy || _acting
                    ? null
                    : () => _sendText(
                          suggestion: _failedInput,
                          showUser: false,
                        ),
                icon: const Icon(Icons.refresh, size: 17),
                label: const Text('Try again'),
              ),
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildQuickSuggestions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(41, 18, 0, 10),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          _suggestionChip(
              'OS quiz next Monday at 11 PM', Icons.school_outlined),
          _suggestionChip(
              'ML assignment tomorrow at 8 PM', Icons.assignment_outlined),
          _suggestionChip('simulate error', Icons.bug_report_outlined),
        ],
      ),
    );
  }

  Widget _suggestionChip(String value, IconData icon) {
    return ActionChip(
      onPressed: _busy || _acting ? null : () => _sendText(suggestion: value),
      avatar: Icon(icon, size: 17, color: const Color(0xFF90C7CF)),
      label: Text(value, style: const TextStyle(fontSize: 11)),
      backgroundColor: const Color(0xFF22304A),
      side: const BorderSide(color: Color(0xFF3D506B)),
      labelStyle: const TextStyle(color: Color(0xFFDAE8FC)),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
    );
  }
}
