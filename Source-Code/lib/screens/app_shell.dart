import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/applya_bottom_nav_bar.dart';
import 'applications_screen.dart';
import 'home_screen.dart';
import 'login_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'services_screen.dart';

/// Main app shell managing the 4-tab bottom navigation:
/// Home, Services, Applications, and Profile.
class AppShell extends StatefulWidget {
  const AppShell({
    super.key,
    this.userName = SampleData.defaultUserName,
    this.userEmail = 'ananya@example.com',
    this.initialIndex = 0,
  });

  final String userName;
  final String userEmail;
  final int initialIndex;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  static const List<String> _titles = [
    'APPLYA',
    'Services',
    'My Applications',
    'Profile',
  ];

  late int _currentIndex;
  late String _userName;
  late String _userEmail;
  List<AppNotificationItem> _notifications =
      List<AppNotificationItem>.from(defaultSampleNotifications);

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex.clamp(0, _titles.length - 1);
    _userName = widget.userName;
    _userEmail = widget.userEmail;
    _loadPersistedState();
  }

  Future<void> _loadPersistedState() async {
    final savedProfile = await StorageService.loadUserProfile();
    final savedReadIds = await StorageService.loadReadNotificationIds();
    if (!mounted) {
      return;
    }
    setState(() {
      if (savedProfile != null) {
        if (savedProfile.fullName.isNotEmpty) {
          _userName = savedProfile.fullName;
        }
        if (savedProfile.email.isNotEmpty) {
          _userEmail = savedProfile.email;
        }
      }
      if (savedReadIds != null) {
        _notifications = _notifications
            .map(
              (item) => savedReadIds.contains(item.id)
                  ? item.copyWith(isRead: true)
                  : item,
            )
            .toList();
      }
    });
  }

  void _selectTab(int index) {
    if (index == _currentIndex) {
      return;
    }
    setState(() {
      _currentIndex = index.clamp(0, _titles.length - 1);
    });
  }

  void _openNotifications() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => NotificationsScreen(
          initialNotifications: _notifications,
          onNotificationsChanged: (updated) {
            setState(() {
              _notifications = updated;
            });
          },
        ),
      ),
    );
  }

  void _signOutToLogin() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((item) => !item.isRead).length;

    final pages = [
      HomeScreen(
        userName: _userName,
        onNavigateTab: _selectTab,
      ),
      const ServicesScreen(),
      const ApplicationsScreen(),
      ProfileScreen(
        userName: _userName,
        userEmail: _userEmail,
        onSignOut: _signOutToLogin,
        onOpenApplications: () => _selectTab(2),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.surfaceWhite,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        titleSpacing: 16,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppTheme.softBlue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.assignment_turned_in_rounded,
                size: 18,
                color: AppTheme.primaryBlue,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              _titles[_currentIndex],
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.2,
                color: AppTheme.deepBlue,
              ),
            ),
          ],
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: AppTheme.borderBlue),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              tooltip: 'Notifications',
              onPressed: _openNotifications,
              icon: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.notifications_outlined,
                    color: AppTheme.textPrimary,
                  ),
                  if (unreadCount > 0)
                    Positioned(
                      right: -1,
                      top: -1,
                      child: Container(
                        width: 9,
                        height: 9,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEF4444),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppTheme.surfaceWhite,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: ApplyaBottomNavBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: _selectTab,
      ),
    );
  }
}
