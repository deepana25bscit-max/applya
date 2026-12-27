import 'package:flutter/material.dart';

import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/status_badge.dart';

/// Notification categories supported in APPLYA.
enum AppNotificationType {
  submitted,
  statusUpdated,
  approved,
  missingDocuments,
}

extension AppNotificationTypeX on AppNotificationType {
  String get label {
    switch (this) {
      case AppNotificationType.submitted:
        return 'Submitted';
      case AppNotificationType.statusUpdated:
        return 'Status Updated';
      case AppNotificationType.approved:
        return 'Approved';
      case AppNotificationType.missingDocuments:
        return 'Missing Docs';
    }
  }

  IconData get icon {
    switch (this) {
      case AppNotificationType.submitted:
        return Icons.upload_file_outlined;
      case AppNotificationType.statusUpdated:
        return Icons.hourglass_top_rounded;
      case AppNotificationType.approved:
        return Icons.check_circle_outline_rounded;
      case AppNotificationType.missingDocuments:
        return Icons.folder_off_outlined;
    }
  }

  Color get accentColor {
    switch (this) {
      case AppNotificationType.submitted:
        return const Color(0xFF4F46E5);
      case AppNotificationType.statusUpdated:
        return AppTheme.primaryBlue;
      case AppNotificationType.approved:
        return const Color(0xFF16A34A);
      case AppNotificationType.missingDocuments:
        return const Color(0xFFD97706);
    }
  }

  Color get badgeBackground {
    switch (this) {
      case AppNotificationType.submitted:
        return const Color(0xFFE0E7FF);
      case AppNotificationType.statusUpdated:
        return const Color(0xFFDBEAFE);
      case AppNotificationType.approved:
        return const Color(0xFFDCFCE7);
      case AppNotificationType.missingDocuments:
        return const Color(0xFFFEF3C7);
    }
  }

  Color get badgeForeground {
    switch (this) {
      case AppNotificationType.submitted:
        return const Color(0xFF3730A3);
      case AppNotificationType.statusUpdated:
        return const Color(0xFF1E40AF);
      case AppNotificationType.approved:
        return const Color(0xFF166534);
      case AppNotificationType.missingDocuments:
        return const Color(0xFF92400E);
    }
  }
}

/// Sample notification model for APPLYA.
class AppNotificationItem {
  const AppNotificationItem({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.dateLabel,
    this.isRead = false,
  });

  final String id;
  final AppNotificationType type;
  final String title;
  final String message;
  final String dateLabel;
  final bool isRead;

  AppNotificationItem copyWith({bool? isRead}) {
    return AppNotificationItem(
      id: id,
      type: type,
      title: title,
      message: message,
      dateLabel: dateLabel,
      isRead: isRead ?? this.isRead,
    );
  }
}

/// Default sample notifications covering all four required event types.
const List<AppNotificationItem> defaultSampleNotifications = [
  AppNotificationItem(
    id: 'notif-1',
    type: AppNotificationType.missingDocuments,
    title: 'Missing documents',
    message:
        'Income Certificate (APP-2026-0392) still needs a signed self-declaration copy.',
    dateLabel: '27 Dec 2026',
    isRead: false,
  ),
  AppNotificationItem(
    id: 'notif-2',
    type: AppNotificationType.statusUpdated,
    title: 'Application status updated',
    message:
        'Passport Renewal (APP-2026-0418) moved to Under Officer Review.',
    dateLabel: '26 Dec 2026',
    isRead: false,
  ),
  AppNotificationItem(
    id: 'notif-3',
    type: AppNotificationType.approved,
    title: 'Application approved',
    message:
        'PAN Card Correction (APP-2026-0351) has been approved. Digital summary is ready.',
    dateLabel: '23 Dec 2026',
    isRead: false,
  ),
  AppNotificationItem(
    id: 'notif-4',
    type: AppNotificationType.submitted,
    title: 'Application submitted',
    message:
        'Driving License Renewal (APP-2026-0327) was submitted to the Transport Department.',
    dateLabel: '20 Dec 2026',
    isRead: true,
  ),
];

/// Notifications screen showing sample alerts with mark-as-read actions.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({
    super.key,
    this.initialNotifications = defaultSampleNotifications,
    this.onNotificationsChanged,
  });

  final List<AppNotificationItem> initialNotifications;
  final ValueChanged<List<AppNotificationItem>>? onNotificationsChanged;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<AppNotificationItem> _notifications;

  @override
  void initState() {
    super.initState();
    _notifications = List<AppNotificationItem>.from(
      widget.initialNotifications,
    );
    _loadReadStatus();
  }

  Future<void> _loadReadStatus() async {
    final savedReadIds = await StorageService.loadReadNotificationIds();
    if (!mounted || savedReadIds == null) {
      return;
    }
    setState(() {
      _notifications = _notifications
          .map(
            (item) => savedReadIds.contains(item.id)
                ? item.copyWith(isRead: true)
                : item,
          )
          .toList();
    });
  }

  int get _unreadCount => _notifications.where((n) => !n.isRead).length;

  Future<void> _persistReadIds() async {
    final readIds = _notifications
        .where((item) => item.isRead)
        .map((item) => item.id)
        .toSet();
    await StorageService.saveReadNotificationIds(readIds);
  }

  void _markAsRead(String id) {
    setState(() {
      _notifications = _notifications
          .map((item) => item.id == id ? item.copyWith(isRead: true) : item)
          .toList();
    });
    _persistReadIds();
    widget.onNotificationsChanged?.call(_notifications);
  }

  void _markAllAsRead() {
    setState(() {
      _notifications =
          _notifications.map((item) => item.copyWith(isRead: true)).toList();
    });
    _persistReadIds();
    widget.onNotificationsChanged?.call(_notifications);
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _unreadCount;

    return Scaffold(
      backgroundColor: AppTheme.softBlue,
      appBar: AppBar(
        backgroundColor: AppTheme.surfaceWhite,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppTheme.deepBlue,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: AppTheme.deepBlue,
          ),
        ),
        actions: [
          if (unreadCount > 0)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: TextButton.icon(
                onPressed: _markAllAsRead,
                icon: const Icon(Icons.done_all_rounded, size: 18),
                label: const Text('Mark all read'),
              ),
            ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppTheme.borderBlue),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _SummaryBanner(
                    totalCount: _notifications.length,
                    unreadCount: unreadCount,
                  ),
                  const SizedBox(height: 16),
                  if (_notifications.isEmpty)
                    const EmptyStateView(
                      icon: Icons.notifications_none_rounded,
                      title: 'No notifications yet',
                      message:
                          'Updates about your applications and documents will appear here.',
                    )
                  else
                    ..._notifications.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _NotificationCard(
                          item: item,
                          onMarkAsRead:
                              item.isRead ? null : () => _markAsRead(item.id),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryBanner extends StatelessWidget {
  const _SummaryBanner({
    required this.totalCount,
    required this.unreadCount,
  });

  final int totalCount;
  final int unreadCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.borderBlue),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTheme.softBlue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.notifications_active_outlined,
              size: 20,
              color: AppTheme.primaryBlue,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  unreadCount == 0
                      ? 'All caught up'
                      : '$unreadCount unread notification${unreadCount == 1 ? '' : 's'}',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                Text(
                  '$totalCount sample alerts shown',
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.item,
    required this.onMarkAsRead,
  });

  final AppNotificationItem item;
  final VoidCallback? onMarkAsRead;

  @override
  Widget build(BuildContext context) {
    final isUnread = !item.isRead;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUnread ? AppTheme.surfaceWhite : const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isUnread ? const Color(0xFF93C5FD) : AppTheme.borderBlue,
          width: isUnread ? 1.4 : 1,
        ),
        boxShadow: isUnread
            ? [
                BoxShadow(
                  color: AppTheme.primaryBlue.withValues(alpha: 0.06),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: item.type.accentColor.withValues(alpha: 0.11),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  item.type.icon,
                  size: 20,
                  color: item.type.accentColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (isUnread) ...[
                          Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.only(right: 6),
                            decoration: const BoxDecoration(
                              color: AppTheme.primaryBlue,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                        Expanded(
                          child: Text(
                            item.title,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight:
                                  isUnread ? FontWeight.w700 : FontWeight.w600,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.dateLabel,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              StatusBadge(
                label: item.type.label,
                backgroundColor: item.type.badgeBackground,
                foregroundColor: item.type.badgeForeground,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            item.message,
            style: const TextStyle(
              fontSize: 13.5,
              height: 1.45,
              color: AppTheme.textSecondary,
            ),
          ),
          if (onMarkAsRead != null) ...[
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onMarkAsRead,
                icon: const Icon(Icons.check_rounded, size: 17),
                label: const Text('Mark as read'),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
            ),
          ] else ...[
            const SizedBox(height: 8),
            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Read',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textMuted,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
