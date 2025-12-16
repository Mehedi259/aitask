// lib/presentation/screens/task_bot/task_bot.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/custom_navigation/custom_navbar.dart';

class TaskBotScreen extends StatefulWidget {
  const TaskBotScreen({super.key});

  @override
  State<TaskBotScreen> createState() => _TaskBotScreenState();
}

class _TaskBotScreenState extends State<TaskBotScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isTyping = false;

  // Conversation state
  String? _conversationState;
  Map<String, dynamic> _taskData = {};

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  double wp(BuildContext context, double percent) =>
      MediaQuery.of(context).size.width * percent / 100;

  double hp(BuildContext context, double percent) =>
      MediaQuery.of(context).size.height * percent / 100;

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleActionButton(String action) {
    setState(() {
      _messages.add(ChatMessage(
        text: action,
        isUser: true,
      ));
    });
    _scrollToBottom();
    _processUserMessage(action);
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;

    String message = _messageController.text.trim();
    setState(() {
      _messages.add(ChatMessage(
        text: message,
        isUser: true,
      ));
      _messageController.clear();
    });
    _scrollToBottom();
    _processUserMessage(message);
  }

  void _processUserMessage(String message) {
    setState(() => _isTyping = true);

    Future.delayed(const Duration(milliseconds: 800), () {
      String botResponse = '';

      if (_conversationState == null) {
        // Initial state - determine what user wants
        if (message.toLowerCase().contains('create') ||
            message.toLowerCase() == 'create task') {
          _conversationState = 'awaiting_task_name';
          botResponse = "Sure, let's create a new task. What's the task about?";
        } else if (message.toLowerCase().contains('view') ||
            message.toLowerCase() == 'view tasks') {
          botResponse = "Here are your current tasks:\n\n• Physics assignment (Due: 26-11-2025)\n• Math homework (Due: 28-11-2025)\n• Project presentation (Due: 30-11-2025)";
          _conversationState = null;
        } else if (message.toLowerCase().contains('plan') ||
            message.toLowerCase() == 'plan my day') {
          botResponse = "Let me help you plan your day. Based on your tasks:\n\n1. Morning (9 AM - 12 PM): Work on Physics assignment\n2. Afternoon (2 PM - 4 PM): Complete Math homework\n3. Evening (5 PM - 7 PM): Prepare project presentation\n\nWould you like to adjust this schedule?";
          _conversationState = null;
        } else {
          botResponse = "Hi! I can help you to manage your task. You can:\n• Create Task\n• View Tasks\n• Plan My Day\n\nWhat would you like to do?";
        }
      } else if (_conversationState == 'awaiting_task_name') {
        _taskData['name'] = message;
        _conversationState = 'awaiting_due_date';
        botResponse = "Got it. When is it due?";
      } else if (_conversationState == 'awaiting_due_date') {
        _taskData['dueDate'] = message;
        _conversationState = 'awaiting_difficulty';
        botResponse = "How difficult is this task?\nOptions:\n• Easy\n• Medium\n• Hard";
      } else if (_conversationState == 'awaiting_difficulty') {
        _taskData['difficulty'] = message;
        botResponse = "Perfect! I've created your task:\n\n📋 ${_taskData['name']}\n📅 Due: ${_taskData['dueDate']}\n⚡ Difficulty: ${_taskData['difficulty']}\n\nTask added successfully! Would you like to create another task?";
        _conversationState = null;
        _taskData = {};
      }

      setState(() {
        _isTyping = false;
        _messages.add(ChatMessage(
          text: botResponse,
          isUser: false,
        ));
      });
      _scrollToBottom();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Taskbot',
          style: TextStyle(
            fontSize: wp(context, 5),
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? _buildEmptyState(context)
                : _buildChatView(context),
          ),

          // Message Input
          Container(
            padding: EdgeInsets.all(wp(context, 4)),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: wp(context, 4)),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(wp(context, 6)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.add, color: Colors.grey[600], size: wp(context, 6)),
                        SizedBox(width: wp(context, 2)),
                        Expanded(
                          child: TextField(
                            controller: _messageController,
                            onSubmitted: (_) => _sendMessage(),
                            decoration: InputDecoration(
                              hintText: 'Write task...',
                              hintStyle: TextStyle(
                                color: Colors.grey[400],
                                fontSize: wp(context, 3.5),
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: wp(context, 3)),
                GestureDetector(
                  onTap: _sendMessage,
                  child: Container(
                    width: wp(context, 12),
                    height: wp(context, 12),
                    decoration: const BoxDecoration(
                      color: Color(0xFF7AB8CC),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.send,
                      color: Colors.white,
                      size: wp(context, 6),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomNavBar(currentIndex: 2),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: wp(context, 5)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // AI Brain Icon
            Container(
              width: wp(context, 50),
              height: wp(context, 50),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F4F8),
                borderRadius: BorderRadius.circular(wp(context, 4)),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Circuit lines
                  CustomPaint(
                    size: Size(wp(context, 50), wp(context, 50)),
                    painter: CircuitPainter(),
                  ),
                  // Brain Icon Container
                  Container(
                    width: wp(context, 20),
                    height: wp(context, 20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7AB8CC),
                      borderRadius: BorderRadius.circular(wp(context, 3)),
                    ),
                    child: Icon(
                      Icons.psychology_outlined,
                      size: wp(context, 12),
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: hp(context, 4)),

            // Welcome Text
            Text(
              'Hi! I can help you to manage your task',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: wp(context, 4.5),
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: hp(context, 5)),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildActionButton(context, 'Create Task', const Color(0xFF5BA896)),
                SizedBox(width: wp(context, 3)),
                _buildActionButton(context, 'View Tasks', const Color(0xFF5BA896)),
                SizedBox(width: wp(context, 3)),
                _buildActionButton(context, 'Plan My Day', const Color(0xFF5BA896)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatView(BuildContext context) {
    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.symmetric(
        horizontal: wp(context, 4),
        vertical: hp(context, 2),
      ),
      itemCount: _messages.length + (_isTyping ? 1 : 0),
      itemBuilder: (context, index) {
        if (_isTyping && index == _messages.length) {
          return _buildTypingIndicator(context);
        }
        return _buildMessageBubble(context, _messages[index]);
      },
    );
  }

  Widget _buildMessageBubble(BuildContext context, ChatMessage message) {
    return Padding(
      padding: EdgeInsets.only(bottom: hp(context, 2)),
      child: Row(
        mainAxisAlignment:
        message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) ...[
            Container(
              width: wp(context, 10),
              height: wp(context, 10),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F4F8),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.psychology_outlined,
                size: wp(context, 6),
                color: const Color(0xFF7AB8CC),
              ),
            ),
            SizedBox(width: wp(context, 2)),
          ],
          Flexible(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: wp(context, 4),
                vertical: hp(context, 1.5),
              ),
              decoration: BoxDecoration(
                color: message.isUser
                    ? const Color(0xFF7AB8CC)
                    : const Color(0xFF3D3D3D),
                borderRadius: BorderRadius.circular(wp(context, 4)),
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  fontSize: wp(context, 3.8),
                  color: Colors.white,
                  height: 1.4,
                ),
              ),
            ),
          ),
          if (message.isUser) ...[
            SizedBox(width: wp(context, 2)),
            Container(
              width: wp(context, 10),
              height: wp(context, 10),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.person,
                size: wp(context, 6),
                color: Colors.grey[600],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTypingIndicator(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: hp(context, 2)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: wp(context, 10),
            height: wp(context, 10),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F4F8),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.psychology_outlined,
              size: wp(context, 6),
              color: const Color(0xFF7AB8CC),
            ),
          ),
          SizedBox(width: wp(context, 2)),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: wp(context, 4),
              vertical: hp(context, 1.5),
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF3D3D3D),
              borderRadius: BorderRadius.circular(wp(context, 4)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildTypingDot(context, 0),
                SizedBox(width: wp(context, 1)),
                _buildTypingDot(context, 200),
                SizedBox(width: wp(context, 1)),
                _buildTypingDot(context, 400),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingDot(BuildContext context, int delay) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Container(
            width: wp(context, 2),
            height: wp(context, 2),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
        );
      },
    );
  }

  Widget _buildActionButton(BuildContext context, String text, Color color) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () => _handleActionButton(text),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(wp(context, 3)),
          ),
          padding: EdgeInsets.symmetric(vertical: hp(context, 1.5)),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: wp(context, 3.5),
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// Chat Message Model
class ChatMessage {
  final String text;
  final bool isUser;

  ChatMessage({
    required this.text,
    required this.isUser,
  });
}

// Custom Painter for Circuit Lines
class CircuitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF7AB8CC).withOpacity(0.3)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();

    // Draw circuit-like lines proportional
    path.moveTo(size.width * 0.5, 0);
    path.lineTo(size.width * 0.5, size.height * 0.15);
    path.lineTo(size.width * 0.3, size.height * 0.15);

    path.moveTo(size.width * 0.5, size.height * 0.15);
    path.lineTo(size.width * 0.7, size.height * 0.15);

    path.moveTo(0, size.height * 0.5);
    path.lineTo(size.width * 0.15, size.height * 0.5);
    path.lineTo(size.width * 0.15, size.height * 0.3);

    path.moveTo(size.width * 0.15, size.height * 0.5);
    path.lineTo(size.width * 0.15, size.height * 0.7);

    path.moveTo(size.width, size.height * 0.5);
    path.lineTo(size.width * 0.85, size.height * 0.5);
    path.lineTo(size.width * 0.85, size.height * 0.3);

    path.moveTo(size.width * 0.85, size.height * 0.5);
    path.lineTo(size.width * 0.85, size.height * 0.7);

    path.moveTo(size.width * 0.5, size.height);
    path.lineTo(size.width * 0.5, size.height * 0.85);
    path.lineTo(size.width * 0.3, size.height * 0.85);

    path.moveTo(size.width * 0.5, size.height * 0.85);
    path.lineTo(size.width * 0.7, size.height * 0.85);

    canvas.drawPath(path, paint);

    final circlePaint = Paint()
      ..color = const Color(0xFF7AB8CC).withOpacity(0.5)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(size.width * 0.3, size.height * 0.15), 3, circlePaint);
    canvas.drawCircle(Offset(size.width * 0.7, size.height * 0.15), 3, circlePaint);
    canvas.drawCircle(Offset(size.width * 0.15, size.height * 0.3), 3, circlePaint);
    canvas.drawCircle(Offset(size.width * 0.15, size.height * 0.7), 3, circlePaint);
    canvas.drawCircle(Offset(size.width * 0.85, size.height * 0.3), 3, circlePaint);
    canvas.drawCircle(Offset(size.width * 0.85, size.height * 0.7), 3, circlePaint);
    canvas.drawCircle(Offset(size.width * 0.3, size.height * 0.85), 3, circlePaint);
    canvas.drawCircle(Offset(size.width * 0.7, size.height * 0.85), 3, circlePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}