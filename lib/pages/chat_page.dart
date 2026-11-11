import 'package:flutter/material.dart';

import '../data/currency.dart';
import '../data/dummy_products.dart';
import '../models/product.dart';
import 'product_detail_page.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key, this.product});

  final Product? product;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  static const Color _background = Color(0xFFF8F6F0);
  static const Color _primary = Color(0xFF2F3E33);
  static const Color _primaryContainer = Color(0xFFE2EBE0);
  static const Color _text = Color(0xFF1C1C1E);
  static const Color _muted = Color(0xFF8E8E93);
  static const Color _border = Color(0xFFDDDCD5);

  late final Product _product = widget.product ?? dummyProducts.first;
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      message: 'Hi! Is the fading on both elbows, or mainly the left one?',
      time: '10:12',
      isMe: true,
    ),
    const _ChatMessage(
      message: 'Hi Maya! Mostly the left elbow. I just added a close-up photo so you can see it clearly 😊',
      time: '10:14',
    ),
    const _ChatMessage(
      message: 'Thank you! Any odor or repairs I should know about?',
      time: '10:16',
      isMe: true,
    ),
    const _ChatMessage(
      message: "No odor and no repairs. It's freshly washed. The cuff thread pull is the only other minus note.",
      time: '10:18',
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final message = _messageController.text.trim();
    if (message.isEmpty) return;
    setState(() {
      _messages.add(
        _ChatMessage(
          message: message,
          time: TimeOfDay.now().format(context),
          isMe: true,
        ),
      );
      _messageController.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _openProduct() {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (_) => ProductDetailPage(product: _product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme.copyWith(
      primary: _primary,
      onPrimary: Colors.white,
      primaryContainer: _primaryContainer,
      onPrimaryContainer: _text,
      surface: Colors.white,
      onSurface: _text,
      outline: _muted,
      outlineVariant: _border,
    );
    final tt = Theme.of(context).textTheme;

    return Theme(
      data: theme.copyWith(
        colorScheme: cs,
        scaffoldBackgroundColor: _background,
        appBarTheme: theme.appBarTheme.copyWith(
          backgroundColor: _background,
          foregroundColor: _text,
        ),
      ),
      child: Scaffold(
        backgroundColor: _background,
        appBar: AppBar(
          backgroundColor: _background,
          foregroundColor: _text,
          centerTitle: false,
          titleSpacing: 0,
          title: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: cs.primaryContainer,
                child: Icon(Icons.storefront_outlined, color: cs.primary),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Nara's Closet",
                    style: tt.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(Icons.circle, size: 8, color: _primary),
                      const SizedBox(width: 4),
                      Text(
                        'Online • replies fast',
                        style: tt.labelSmall?.copyWith(color: cs.outline),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        body: LayoutBuilder(
          builder: (context, constraints) {
            final contentWidth = constraints.maxWidth < 720
                ? constraints.maxWidth
                : 720.0;
            return Center(
              child: SizedBox(
                width: contentWidth,
                child: Column(
                  children: [
                    _ProductBanner(
                      product: _product,
                      colorScheme: cs,
                      textTheme: tt,
                      onTap: _openProduct,
                    ),
                    Expanded(
                      child: _MessageList(
                        messages: _messages,
                        controller: _scrollController,
                      ),
                    ),
                    _InputBar(
                      controller: _messageController,
                      onSend: _sendMessage,
                      colorScheme: cs,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ProductBanner extends StatelessWidget {
  const _ProductBanner({
    required this.product,
    required this.colorScheme,
    required this.textTheme,
    required this.onTap,
  });

  final Product product;
  final ColorScheme colorScheme;
  final TextTheme textTheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: product.imageUrl.isEmpty
                      ? ColoredBox(
                          color: colorScheme.primaryContainer,
                          child: Icon(
                            Icons.checkroom,
                            color: colorScheme.primary,
                          ),
                        )
                      : product.hasLocalImage
                      ? Image.asset(
                          product.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => ColoredBox(
                            color: colorScheme.primaryContainer,
                            child: Icon(
                              Icons.checkroom,
                              color: colorScheme.primary,
                            ),
                          ),
                        )
                      : Image.network(
                          product.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => ColoredBox(
                            color: colorScheme.primaryContainer,
                            child: Icon(
                              Icons.checkroom,
                              color: colorScheme.primary,
                            ),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DISCUSSING THIS ITEM',
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.outline,
                        letterSpacing: 0.8,
                      ),
                    ),
                    Text(
                      product.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      '${formatRupiah(product.price)} • ${product.condition}',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colorScheme.outline),
            ],
          ),
        ),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({
    required this.controller,
    required this.onSend,
    required this.colorScheme,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(12),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSend(),
                decoration: InputDecoration(
                  hintText: 'Message Nara...',
                  filled: true,
                  fillColor: Theme.of(context).scaffoldBackgroundColor,
                  suffixIcon: const Icon(
                    Icons.sentiment_satisfied_alt_outlined,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(28),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            _CircleIconButton(
              icon: Icons.send_outlined,
              size: 48,
              background: colorScheme.primary,
              iconColor: colorScheme.onPrimary,
              onTap: onSend,
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageList extends StatelessWidget {
  const _MessageList({required this.messages, required this.controller});

  final List<_ChatMessage> messages;
  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return ListView(
      controller: controller,
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            const Expanded(child: Divider()),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'TODAY',
                style: tt.labelSmall?.copyWith(
                  color: cs.outline,
                  letterSpacing: 1,
                ),
              ),
            ),
            const Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 8),
        for (final message in messages) ...[
          _ChatBubble(
            message: message.message,
            time: message.time,
            isMe: message.isMe,
          ),
          const SizedBox(height: 8),
        ],
        Align(
          alignment: Alignment.centerLeft,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 250),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cs.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'YOUR OFFER',
                      style: tt.labelSmall?.copyWith(
                        color: cs.primary,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Icon(Icons.sell_outlined, size: 16, color: cs.primary),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  formatRupiah(170000),
                  style: tt.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Text(
                  'Waiting for seller response',
                  style: tt.bodySmall?.copyWith(color: cs.outline),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({
    required this.message,
    required this.time,
    this.isMe = false,
  });

  final String message;
  final String time;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final background = isMe ? cs.primary : cs.surface;
    final foreground = isMe ? cs.onPrimary : cs.onSurface;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 280),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(message, style: tt.bodyMedium?.copyWith(color: foreground)),
              const SizedBox(height: 4),
              Text(
                time,
                style: tt.labelSmall?.copyWith(
                  color: foreground.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({
    required this.icon,
    required this.onTap,
    this.size = 44,
    this.background,
    this.iconColor,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final Color? background;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background ?? Theme.of(context).colorScheme.surface,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Icon(icon, size: 20, color: iconColor),
        ),
      ),
    );
  }
}

class _ChatMessage {
  const _ChatMessage({
    required this.message,
    required this.time,
    this.isMe = false,
  });

  final String message;
  final String time;
  final bool isMe;
}
