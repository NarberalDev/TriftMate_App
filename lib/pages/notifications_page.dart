import 'package:flutter/material.dart';

import '../navigation/app_routes.dart';
import 'filter_page.dart';
import 'search_page.dart';

class _ResponsiveContent extends StatelessWidget {
  const _ResponsiveContent({required this.maxWidth, required this.child});

  final double maxWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth < maxWidth
            ? constraints.maxWidth
            : maxWidth;
        return Center(
          child: SizedBox(width: width, child: child),
        );
      },
    );
  }
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  static const List<_NotificationData> _notifications = [
    _NotificationData(
      icon: Icons.local_shipping_outlined,
      title: 'Your piece is on its way!',
      body: 'Olive Linen Work Jacket is in transit with J&T. Estimated arrival Oct 3–4.',
      time: '5 min ago',
      action: 'Track order',
      unread: true,
    ),
    _NotificationData(
      icon: Icons.chat_bubble_outline,
      title: "New message from Nara's Closet",
      body:
          '"Hi Maya! I\'ve added a close-up photo so you can see it clearly."',
      time: '12 min ago',
      action: 'Reply',
      unread: true,
    ),
    _NotificationData(
      icon: Icons.trending_down,
      title: 'A favorite, for a little less',
      body: 'Canvas City Tote dropped from Rp 110k to Rp 95k. Still looking for a new home.',
      time: '1 hr ago',
      action: 'View item',
      unread: true,
      peach: true,
    ),
    _NotificationData(
      icon: Icons.check_circle_outline,
      title: 'Payment received',
      body: 'Rp 203.000 paid for order #TM10281. Your payment is safely held until delivery.',
      time: 'Oct 1 • 10:20',
      action: 'View receipt',
    ),
    _NotificationData(
      icon: Icons.eco_outlined,
      title: 'Small choices. Bigger change.',
      body: 'Join Wear the Change: give a pre-loved piece its next chapter.',
      time: 'Oct 1 • 09:00',
      action: 'Explore campaign',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: _ResponsiveContent(
          maxWidth: 640,
          child: Column(
            children: [
              const StatusBarRow(),
              _buildHeader(context),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                  children: [
                    _buildUnreadSummary(),
                    const SizedBox(height: 22),
                    ..._buildSection(
                      'Today',
                      _notifications.where((n) => n.unread),
                    ),
                    const SizedBox(height: 10),
                    ..._buildSection(
                      'Yesterday',
                      _notifications.where((n) => !n.unread),
                    ),
                  ],
                ),
              ),
              const ThriftBottomNav(currentIndex: 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
      child: Row(
        children: [
          _CircleButton(
            icon: Icons.chevron_left,
            onTap: () => Navigator.maybePop(context),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'Notifications',
                style: TextStyle(
                  fontSize: AppText.headerTitle,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                ),
              ),
            ),
          ),
          _CircleButton(
            icon: Icons.settings_outlined,
            onTap: () => Navigator.pushNamed(context, AppRoutes.settings),
          ),
        ],
      ),
    );
  }

  Widget _buildUnreadSummary() {
    const unreadCount = 3;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.sageFill,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            '$unreadCount unread',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.darkGreen,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const Text(
          'Mark all as read',
          style: TextStyle(
            fontSize: 12,
            color: AppColors.darkGreen,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  List<Widget> _buildSection(
    String title,
    Iterable<_NotificationData> notifications,
  ) {
    return [
      Text(
        title,
        style: const TextStyle(
          fontSize: AppText.sectionLabel,
          fontWeight: FontWeight.w700,
          color: AppColors.darkText,
        ),
      ),
      const SizedBox(height: 12),
      for (final notification in notifications) ...[
        _NotificationCard(notification: notification),
        const SizedBox(height: 12),
      ],
    ];
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, size: 22, color: AppColors.darkText),
        ),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({required this.notification});

  final _NotificationData notification;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.lightBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: notification.peach
                  ? const Color(0xFFF9E6DA)
                  : AppColors.sageFill,
              shape: BoxShape.circle,
            ),
            child: Icon(
              notification.icon,
              size: 21,
              color: AppColors.darkGreen,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.darkText,
                        ),
                      ),
                    ),
                    if (notification.unread) ...[
                      const SizedBox(width: 8),
                      const CircleAvatar(
                        radius: 4,
                        backgroundColor: AppColors.darkGreen,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  notification.body,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.45,
                    color: AppColors.textMuted,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      notification.action,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.darkGreen,
                      ),
                    ),
                    const Text(
                      '•',
                      style: TextStyle(color: AppColors.textMuted),
                    ),
                    Text(
                      notification.time,
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationData {
  const _NotificationData({
    required this.icon,
    required this.title,
    required this.body,
    required this.time,
    required this.action,
    this.unread = false,
    this.peach = false,
  });

  final IconData icon;
  final String title;
  final String body;
  final String time;
  final String action;
  final bool unread;
  final bool peach;
}
