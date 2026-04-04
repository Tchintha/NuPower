import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../backend/chatbot_service.dart';
import '../backend/app_localization.dart';
import '../ui/portal_design.dart';
import 'dart:convert';

class ChatbotPage extends StatefulWidget {
  const ChatbotPage({super.key});

  @override
  State<ChatbotPage> createState() => _ChatbotPageState();
}

class _ChatbotPageState extends State<ChatbotPage> {
  late ChatbotService _chatbotService;
  late TextEditingController _messageController;
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

  final List<String> _quickActions = [
    'uranium',
    'mining',
    'safety',
    'market',
  ];

  @override
  void initState() {
    super.initState();
    _chatbotService = ChatbotService();
    _messageController = TextEditingController();

    // Initial welcome if history is empty
    if (_chatbotService.conversationHistory.isEmpty) {
      Timer(const Duration(milliseconds: 500), () {
        _addBotMessage(context.translate('welcome_chat'));
      });
    }
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _addMessage(ChatMessage message) {
    _chatbotService.addMessage(message);
    _listKey.currentState?.insertItem(
      _chatbotService.conversationHistory.length - 1,
      duration: const Duration(milliseconds: 400),
    );
    _scrollToBottom();
  }

  void _addBotMessage(String content, {List<SearchResult>? searchResults}) {
    _addMessage(ChatMessage(
      content: content,
      isUser: false,
      searchResults: searchResults,
    ));
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 500),
          curve: PortalAnimations.easeOutCubic,
        );
      }
    });
  }

  Future<void> _handleSendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty || _isLoading) return;

    _messageController.clear();
    _addMessage(ChatMessage(content: text, isUser: true));

    setState(() => _isLoading = true);
    _scrollToBottom();

    try {
      final responseBody = await _chatbotService.generateResponse(text);
      
      // The API call itself provides a natural delay

      _addBotMessage(responseBody);
    } catch (e) {
      _addBotMessage('${context.translate('error')}: $e');
    } finally {
      setState(() => _isLoading = false);
      _scrollToBottom();
    }
  }

  Future<void> _handleQuickAction(String actionKey) async {
    final query = context.translate(actionKey);
    _messageController.text = query;
    _handleSendMessage();
  }

  void _clearChat() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(context.translate('confirm')),
        content: const Text('Clear conversation history?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.translate('cancel')),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: PortalColors.error,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _chatbotService.clearHistory();
                // Add welcome back
                _addBotMessage(context.translate('welcome_chat'));
              });
            },
            child: Text(context.translate('delete')),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWide = size.width > 800;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background decoration
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: PortalColors.brandPrimary.withOpacity(0.05),
              ),
            ),
          ),
          
          Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: isWide ? 800 : double.infinity),
                    child: _buildChatList(),
                  ),
                ),
              ),
              if (!_isLoading) _buildQuickActions(),
              _buildInputArea(isWide),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top, bottom: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            border: const Border(bottom: BorderSide(color: Color(0x0A000000))),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    // This opens the drawer of the AppShell Scaffold
                    Scaffold.of(context).openDrawer();
                  },
                  icon: const Icon(Icons.menu_rounded, color: PortalColors.textSoft),
                ),
                const Expanded(
                  child: Text(
                    'NuChat',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 22,
                      color: PortalColors.brandPrimary,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: _clearChat,
                  icon: const Icon(Icons.delete_outline_rounded, color: PortalColors.textSoft),
                  tooltip: 'Clear history',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChatList() {
    return AnimatedList(
      key: _listKey,
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      initialItemCount: _chatbotService.conversationHistory.length,
      itemBuilder: (context, index, animation) {
        final message = _chatbotService.conversationHistory[index];
        return SlideTransition(
          position: animation.drive(
            Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero)
                .chain(CurveTween(curve: PortalAnimations.easeOutCubic)),
          ),
          child: FadeTransition(
            opacity: animation,
            child: _MessageBubble(message: message),
          ),
        );
      },
    );
  }

  Widget _buildQuickActions() {
    return Container(
      height: 48,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _quickActions.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ActionChip(
              label: Text(context.translate(_quickActions[index])),
              labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
              backgroundColor: PortalColors.brandPrimary.withOpacity(0.05),
              side: BorderSide(color: PortalColors.brandPrimary.withOpacity(0.1)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              onPressed: () => _handleQuickAction(_quickActions[index]),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInputArea(bool isWide) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.of(context).padding.bottom + 16),
      decoration: const BoxDecoration(
        color: Colors.white,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: isWide ? 800 : double.infinity),
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 10,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {}, 
                  icon: const Icon(Icons.add_circle_outline_rounded, color: PortalColors.textSoft),
                ),
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    onSubmitted: (_) => _handleSendMessage(),
                    decoration: InputDecoration(
                      hintText: context.translate('ask_question'),
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: PortalColors.textSoft.withOpacity(0.5)),
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                _buildSendButton(),
                const SizedBox(width: 6),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSendButton() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: _isLoading ? null : PortalGradients.brand,
        color: _isLoading ? Colors.grey[300] : null,
      ),
      child: IconButton(
        onPressed: _isLoading ? null : _handleSendMessage,
        icon: _isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
            : const Icon(Icons.arrow_upward_rounded, color: Colors.white),
      ),
    );
  }
}

class _BotAvatar extends StatelessWidget {
  final bool isOnline;
  const _BotAvatar({required this.isOnline});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            gradient: PortalGradients.brand,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: PortalColors.brandPrimary.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 22),
        ),
        if (isOnline)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: const Color(0xFF10B981),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;
  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            Container(
              margin: const EdgeInsets.only(right: 8, bottom: 4),
              child: CircleAvatar(
                radius: 14,
                backgroundColor: PortalColors.brandPrimary.withOpacity(0.1),
                child: const Icon(Icons.auto_awesome_rounded, size: 14, color: PortalColors.brandPrimary),
              ),
            ),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                gradient: isUser ? PortalGradients.brand : null,
                color: isUser ? null : const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(20),
                  topRight: const Radius.circular(20),
                  bottomLeft: Radius.circular(isUser ? 20 : 4),
                  bottomRight: Radius.circular(isUser ? 4 : 20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isUser ? 0.1 : 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildContentWithAnalytics(message.content, isUser),
                  const SizedBox(height: 4),
                  Text(
                    '${message.timestamp.hour}:${message.timestamp.minute.toString().padLeft(2, '0')}',
                    style: TextStyle(
                      fontSize: 10,
                      color: isUser ? Colors.white70 : Colors.black38,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isUser) const SizedBox(width: 32), 
        ],
      ),
    );
  }

  Widget _buildContentWithAnalytics(String content, bool isUser) {
    // Regex to find [[ANALYTICS:{...}]]
    final regex = RegExp(r'\[\[ANALYTICS:(.*?)\]\]');
    final match = regex.firstMatch(content);

    if (match == null) {
      return Text(
        content,
        style: TextStyle(
          color: isUser ? Colors.white : PortalColors.textSoftDark,
          fontSize: 15,
          height: 1.5,
          fontWeight: FontWeight.w500,
        ),
      );
    }

    // Split content into text and analytics
    final textPart = content.replaceFirst(match.group(0)!, '').trim();
    final jsonStr = match.group(1)!;
    String mode = 'current';
    Map<String, dynamic>? data;
    List<dynamic>? listData;

    try {
      final decoded = jsonDecode(jsonStr);
      if (decoded['type'] == 'env') {
        mode = decoded['mode'] ?? 'current';
        if (mode == 'current') {
          data = decoded['data']?['current'];
        } else if (mode == 'forecast') {
          listData = decoded['data']?['forecast'];
        } else if (mode == 'history') {
          listData = decoded['data']?['history'];
        }
      }
    } catch (_) {}

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (textPart.isNotEmpty)
          Text(
            textPart,
            style: TextStyle(
              color: isUser ? Colors.white : PortalColors.textSoftDark,
              fontSize: 15,
              height: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        if (data != null || listData != null) ...[
          const SizedBox(height: 12),
          _EnvironmentAnalyticsCard(mode: mode, data: data, listData: listData),
        ],
      ],
    );
  }
}

class _EnvironmentAnalyticsCard extends StatelessWidget {
  final String mode;
  final Map<String, dynamic>? data;
  final List<dynamic>? listData;

  const _EnvironmentAnalyticsCard({
    required this.mode,
    this.data,
    this.listData,
  });

  @override
  Widget build(BuildContext context) {
    String title = 'Environmental Analysis';
    if (mode == 'forecast') title = 'Environmental Forecast';
    if (mode == 'history') title = 'Historical Trends';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEEEEEE)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: PortalColors.brandPrimary,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          if (mode == 'current' && data != null) _buildCurrentGrid(data!),
          if ((mode == 'forecast' || mode == 'history') && listData != null) _buildTrendList(listData!),
        ],
      ),
    );
  }

  Widget _buildCurrentGrid(Map<String, dynamic> current) {
    final List<Map<String, String>> items = [];
    if (current['air'] != null) items.add({'label': 'Air Quality', 'value': '${current['air']} AQI'});
    if (current['noise'] != null) items.add({'label': 'Noise Level', 'value': '${current['noise']} dB'});
    if (current['temp'] != null) items.add({'label': 'Temperature', 'value': '${current['temp']}°C'});
    if (current['water'] != null) items.add({'label': 'Water Quality', 'value': current['water'].toString()});
    if (current['pollen'] != null) items.add({'label': 'Pollen Index', 'value': current['pollen'].toString()});
    if (current['uv'] != null) items.add({'label': 'UV Index', 'value': current['uv'].toString()});

    return Wrap(
      spacing: 16,
      runSpacing: 12,
      children: items.map((item) => _buildDataItem(item['label']!, item['value']!)).toList(),
    );
  }

  Widget _buildTrendList(List<dynamic> list) {
    // Show top 4 items for brevity
    final items = list.take(4).toList();
    
    return Column(
      children: items.map((item) {
        String label = 'Item';
        String value = 'Value';
        
        // Meersens often uses 'datetime' or similar for list items
        if (item is Map) {
          label = item['datetime']?.toString().split('T').first ?? 'Result';
          value = item['index']?['value']?.toString() ?? item['value']?.toString() ?? 'Data';
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 13, color: PortalColors.textSoft),
              ),
              Text(
                value,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: PortalColors.textSoftDark),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDataItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w700,
            color: PortalColors.textSoft,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: PortalColors.textSoftDark,
          ),
        ),
      ],
    );
  }
}
