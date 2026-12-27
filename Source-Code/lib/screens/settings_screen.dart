import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/section_header.dart';

/// Settings and Help screen for APPLYA.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    this.isDarkMode = false,
    this.onDarkModeChanged,
    this.appVersion = '1.0.0',
  });

  final bool isDarkMode;
  final ValueChanged<bool>? onDarkModeChanged;
  final String appVersion;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late bool _darkModeEnabled;
  bool _notificationsEnabled = true;
  bool _deadlineReminders = true;
  bool _missingDocAlerts = true;

  @override
  void initState() {
    super.initState();
    _darkModeEnabled = widget.isDarkMode;
  }

  void _toggleDarkMode(bool value) {
    setState(() {
      _darkModeEnabled = value;
    });
    widget.onDarkModeChanged?.call(value);

    if (widget.onDarkModeChanged == null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            content: Text(
              value
                  ? 'Dark mode preference set (preview).'
                  : 'Light mode preference set (preview).',
            ),
          ),
        );
    }
  }

  void _showNotificationSettingsSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surfaceWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setSheetState) => SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppTheme.borderNeutral,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Notification Settings',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Choose which sample application alerts you want to see.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppTheme.textSecondary,
                  ),
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'All notifications',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  subtitle: const Text(
                    'Status updates, approvals, and submissions',
                    style: TextStyle(fontSize: 12.5, color: AppTheme.textMuted),
                  ),
                  value: _notificationsEnabled,
                  onChanged: (value) {
                    setSheetState(() {
                      _notificationsEnabled = value;
                    });
                    setState(() {
                      _notificationsEnabled = value;
                    });
                  },
                ),
                const Divider(color: AppTheme.borderBlue),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Deadline reminders',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  subtitle: const Text(
                    'Upcoming submission or renewal dates',
                    style: TextStyle(fontSize: 12.5, color: AppTheme.textMuted),
                  ),
                  value: _deadlineReminders,
                  onChanged: _notificationsEnabled
                      ? (value) {
                          setSheetState(() {
                            _deadlineReminders = value;
                          });
                          setState(() {
                            _deadlineReminders = value;
                          });
                        }
                      : null,
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Missing document alerts',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  subtitle: const Text(
                    'Reminders for incomplete document checklists',
                    style: TextStyle(fontSize: 12.5, color: AppTheme.textMuted),
                  ),
                  value: _missingDocAlerts,
                  onChanged: _notificationsEnabled
                      ? (value) {
                          setSheetState(() {
                            _missingDocAlerts = value;
                          });
                          setState(() {
                            _missingDocAlerts = value;
                          });
                        }
                      : null,
                ),
                const SizedBox(height: 14),
                FilledButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  child: const Text('Done'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showInfoDialog({
    required String title,
    required String body,
  }) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(title),
        content: SingleChildScrollView(
          child: Text(
            body,
            style: const TextStyle(
              fontSize: 14,
              height: 1.5,
              color: AppTheme.textSecondary,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.softBlue,
      appBar: AppBar(
        backgroundColor: AppTheme.surfaceWhite,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: Navigator.of(context).canPop()
            ? IconButton(
                tooltip: 'Back',
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: AppTheme.deepBlue,
                ),
                onPressed: () => Navigator.of(context).pop(),
              )
            : null,
        title: const Text(
          'Settings & Help',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w800,
            color: AppTheme.deepBlue,
          ),
        ),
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
                  const SectionHeader(title: 'Preferences'),
                  const SizedBox(height: 10),
                  _SettingsCard(
                    children: [
                      SwitchListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        secondary: const _OptionIcon(
                          icon: Icons.dark_mode_outlined,
                        ),
                        title: const Text(
                          'Dark mode',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        subtitle: const Text(
                          'Switch between light and dark appearance',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: AppTheme.textMuted,
                          ),
                        ),
                        value: _darkModeEnabled,
                        onChanged: _toggleDarkMode,
                      ),
                      const _OptionDivider(),
                      _SettingsOptionTile(
                        icon: Icons.notifications_outlined,
                        title: 'Notification settings',
                        subtitle: _notificationsEnabled
                            ? 'Enabled — tap to customize alerts'
                            : 'Notifications paused',
                        onTap: _showNotificationSettingsSheet,
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const SectionHeader(title: 'Legal & Support'),
                  const SizedBox(height: 10),
                  _SettingsCard(
                    children: [
                      _SettingsOptionTile(
                        icon: Icons.privacy_tip_outlined,
                        title: 'Privacy Policy',
                        subtitle: 'How APPLYA keeps your records on-device',
                        onTap: () => _showInfoDialog(
                          title: 'Privacy Policy',
                          body:
                              'APPLYA is designed as an offline-first application '
                              'organizer. Your sample checklists and records stay '
                              'on your device.\n\n'
                              'Please avoid storing sensitive passwords or full '
                              'national ID numbers inside plain text notes.',
                        ),
                      ),
                      const _OptionDivider(),
                      _SettingsOptionTile(
                        icon: Icons.description_outlined,
                        title: 'Terms and Conditions',
                        subtitle: 'Usage guidelines and sample data disclaimer',
                        onTap: () => _showInfoDialog(
                          title: 'Terms and Conditions',
                          body:
                              'APPLYA provides general service information, '
                              'checklists, and tracking tools for personal '
                              'organization.\n\n'
                              'Official eligibility, fees, and processing times '
                              'are determined solely by the respective government '
                              'departments.',
                        ),
                      ),
                      const _OptionDivider(),
                      _SettingsOptionTile(
                        icon: Icons.help_outline_rounded,
                        title: 'Help and Support',
                        subtitle: 'FAQs, tips, and support contact info',
                        onTap: () => _showInfoDialog(
                          title: 'Help and Support',
                          body:
                              '• Browse Services to view commonly required documents.\n'
                              '• Use the Documents Checklist to save progress locally.\n'
                              '• Check My Applications to review status and timelines.\n\n'
                              'Need assistance? Contact support@applya.example.',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const SectionHeader(title: 'App Information'),
                  const SizedBox(height: 10),
                  _SettingsCard(
                    children: [
                      _SettingsOptionTile(
                        icon: Icons.info_outline_rounded,
                        title: 'About APPLYA',
                        subtitle: 'Government Services Application Organizer',
                        onTap: () => _showInfoDialog(
                          title: 'About APPLYA',
                          body:
                              'APPLYA helps citizens discover government services, '
                              'understand application requirements, organize '
                              'documents, and track application status in one '
                              'clean, organized place.',
                        ),
                      ),
                      const _OptionDivider(),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            const _OptionIcon(icon: Icons.tag_rounded),
                            const SizedBox(width: 14),
                            const Expanded(
                              child: Text(
                                'App version',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.textPrimary,
                                ),
                              ),
                            ),
                            Text(
                              widget.appVersion,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.primaryBlue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.surfaceWhite,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: AppTheme.borderBlue),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }
}

class _SettingsOptionTile extends StatelessWidget {
  const _SettingsOptionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            _OptionIcon(icon: icon),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppTheme.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppTheme.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionIcon extends StatelessWidget {
  const _OptionIcon({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppTheme.softBlue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 20, color: AppTheme.primaryBlue),
    );
  }
}

class _OptionDivider extends StatelessWidget {
  const _OptionDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      indent: 62,
      color: AppTheme.borderBlue,
    );
  }
}
