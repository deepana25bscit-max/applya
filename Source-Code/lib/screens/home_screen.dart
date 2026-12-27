import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme/app_theme.dart';
import '../widgets/section_header.dart';
import '../widgets/service_quick_card.dart';
import '../widgets/status_badge.dart';
import '../widgets/summary_metric_card.dart';

/// APPLYA Home Dashboard powered by sample data (no backend yet).
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.userName = SampleData.defaultUserName,
    this.onNavigateTab,
  });

  final String userName;
  final ValueChanged<int>? onNavigateTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<SampleServiceItem> get _filteredServices {
    final trimmed = _query.trim().toLowerCase();
    if (trimmed.isEmpty) {
      return SampleData.quickServices;
    }
    return SampleData.quickServices.where((service) {
      return service.title.toLowerCase().contains(trimmed) ||
          service.category.toLowerCase().contains(trimmed) ||
          service.description.toLowerCase().contains(trimmed);
    }).toList();
  }

  void _showServiceSheet(SampleServiceItem service) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surfaceWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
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
              const SizedBox(height: 18),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: service.accentColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    service.icon,
                    color: service.accentColor,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      Text(
                        '${service.category} • ${service.estimatedTime} • ${service.feeLabel}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              service.description,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            const Text(
              'Commonly required documents',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            ...service.requiredDocs.map(
              (doc) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle_outline_rounded,
                      size: 18,
                      color: AppTheme.primaryBlue,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        doc,
                        style: const TextStyle(
                          fontSize: 13.5,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () {
                Navigator.of(sheetContext).pop();
                widget.onNavigateTab?.call(1);
              },
              child: const Text('Explore in Services'),
            ),
          ],
        ),
        ),
      ),
    );
  }

  void _showApplicationSheet(SampleApplicationItem app) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surfaceWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) => SafeArea(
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
              const SizedBox(height: 18),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        app.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${app.department} • ${app.referenceNumber}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                StatusBadge(
                  label: app.status.label,
                  backgroundColor: app.status.backgroundColor,
                  foregroundColor: app.status.foregroundColor,
                ),
              ],
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: app.progress,
                minHeight: 8,
                backgroundColor: AppTheme.borderBlue,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  AppTheme.primaryBlue,
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Next step: ${app.nextStep}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 6),
            Text(
              app.updatedLabel,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: () {
                Navigator.of(sheetContext).pop();
                widget.onNavigateTab?.call(2);
              },
              child: const Text('View in My Applications'),
            ),
          ],
        ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final apps = SampleData.myApplications;
    final totalCount = apps.length;
    final inProgressCount = apps
        .where(
          (a) =>
              a.status == SampleApplicationStatus.underReview ||
              a.status == SampleApplicationStatus.submitted,
        )
        .length;
    final pendingDocsCount = apps
        .where((a) => a.status == SampleApplicationStatus.pendingDocs)
        .length;
    final approvedCount = apps
        .where((a) => a.status == SampleApplicationStatus.approved)
        .length;
    final filteredServices = _filteredServices;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 720;
        final serviceColumns = constraints.maxWidth >= 960
            ? 3
            : (isWide ? 3 : 2);
        final summaryColumns = isWide ? 4 : 2;

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: isWide ? 28 : 16,
            vertical: 16,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1080),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _WelcomeHeroCard(
                    userName: widget.userName,
                    activeCount: inProgressCount + pendingDocsCount,
                    searchController: _searchController,
                    onSearchChanged: (value) {
                      setState(() {
                        _query = value;
                      });
                    },
                    onClearSearch: () {
                      _searchController.clear();
                      setState(() {
                        _query = '';
                      });
                    },
                  ),
                  const SizedBox(height: 22),
                  const SectionHeader(title: 'Application Status Summary'),
                  const SizedBox(height: 12),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: summaryColumns,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: isWide ? 1.7 : 1.55,
                    children: [
                      SummaryMetricCard(
                        label: 'Total Applications',
                        value: '$totalCount',
                        icon: Icons.assignment_outlined,
                        accentColor: AppTheme.primaryBlue,
                        onTap: () => widget.onNavigateTab?.call(2),
                      ),
                      SummaryMetricCard(
                        label: 'In Progress',
                        value: '$inProgressCount',
                        icon: Icons.hourglass_top_rounded,
                        accentColor: const Color(0xFF0284C7),
                        onTap: () => widget.onNavigateTab?.call(2),
                      ),
                      SummaryMetricCard(
                        label: 'Pending Docs',
                        value: '$pendingDocsCount',
                        icon: Icons.folder_open_outlined,
                        accentColor: const Color(0xFFD97706),
                        onTap: () => widget.onNavigateTab?.call(2),
                      ),
                      SummaryMetricCard(
                        label: 'Approved',
                        value: '$approvedCount',
                        icon: Icons.check_circle_outline_rounded,
                        accentColor: const Color(0xFF16A34A),
                        onTap: () => widget.onNavigateTab?.call(2),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SectionHeader(
                    title: 'Quick Access Services',
                    actionLabel: 'See all',
                    onActionTap: () => widget.onNavigateTab?.call(1),
                  ),
                  const SizedBox(height: 12),
                  if (filteredServices.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceWhite,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppTheme.borderBlue),
                      ),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.search_off_rounded,
                            size: 32,
                            color: AppTheme.textMuted,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'No services match "$_query"',
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Try searching for Passport, PAN, License, or Certificate.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              color: AppTheme.textMuted,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredServices.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: serviceColumns,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        childAspectRatio: isWide ? 1.8 : 1.35,
                      ),
                      itemBuilder: (context, index) {
                        final service = filteredServices[index];
                        return ServiceQuickCard(
                          service: service,
                          onTap: () => _showServiceSheet(service),
                        );
                      },
                    ),
                  const SizedBox(height: 24),
                  if (isWide)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 6,
                          child: _buildMyApplicationsSection(apps),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          flex: 5,
                          child: _buildRecentActivitiesSection(),
                        ),
                      ],
                    )
                  else ...[
                    _buildMyApplicationsSection(apps),
                    const SizedBox(height: 24),
                    _buildRecentActivitiesSection(),
                  ],
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildMyApplicationsSection(List<SampleApplicationItem> apps) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: 'My Applications',
          actionLabel: 'View all',
          onActionTap: () => widget.onNavigateTab?.call(2),
        ),
        const SizedBox(height: 12),
        ...apps.take(3).map(
              (app) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ApplicationPreviewCard(
                  application: app,
                  onTap: () => _showApplicationSheet(app),
                ),
              ),
            ),
      ],
    );
  }

  Widget _buildRecentActivitiesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(title: 'Recent Activities'),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: AppTheme.surfaceWhite,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppTheme.borderBlue),
          ),
          child: Column(
            children: [
              for (int i = 0; i < SampleData.recentActivities.length; i++) ...[
                _ActivityRow(activity: SampleData.recentActivities[i]),
                if (i < SampleData.recentActivities.length - 1)
                  const Divider(
                    height: 1,
                    indent: 62,
                    color: AppTheme.borderBlue,
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _WelcomeHeroCard extends StatelessWidget {
  const _WelcomeHeroCard({
    required this.userName,
    required this.activeCount,
    required this.searchController,
    required this.onSearchChanged,
    required this.onClearSearch,
  });

  final String userName;
  final int activeCount;
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onClearSearch;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryBlue, AppTheme.deepBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppTheme.deepBlue.withValues(alpha: 0.18),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome back, $userName',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'You have $activeCount active applications to keep an eye on today.',
            style: TextStyle(
              fontSize: 13.5,
              color: Colors.white.withValues(alpha: 0.88),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: searchController,
            onChanged: onSearchChanged,
            style: const TextStyle(
              fontSize: 14,
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w500,
            ),
            decoration: InputDecoration(
              filled: true,
              fillColor: AppTheme.surfaceWhite,
              hintText: 'Search government services...',
              hintStyle: const TextStyle(
                color: AppTheme.textMuted,
                fontSize: 14,
              ),
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: AppTheme.primaryBlue,
              ),
              suffixIcon: searchController.text.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(
                        Icons.close_rounded,
                        size: 19,
                        color: AppTheme.textMuted,
                      ),
                      onPressed: onClearSearch,
                    )
                  : null,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(
                  color: Color(0xFF93C5FD),
                  width: 2,
                ),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ApplicationPreviewCard extends StatelessWidget {
  const _ApplicationPreviewCard({
    required this.application,
    required this.onTap,
  });

  final SampleApplicationItem application;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final progressPercent = (application.progress * 100).round();

    return Material(
      color: AppTheme.surfaceWhite,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppTheme.borderBlue),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          application.title,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${application.department} • ${application.referenceNumber}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: AppTheme.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  StatusBadge(
                    label: application.status.label,
                    backgroundColor: application.status.backgroundColor,
                    foregroundColor: application.status.foregroundColor,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: application.progress,
                  minHeight: 6,
                  backgroundColor: AppTheme.borderBlue,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    application.status == SampleApplicationStatus.approved
                        ? const Color(0xFF16A34A)
                        : AppTheme.primaryBlue,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      application.updatedLabel,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppTheme.textMuted,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '$progressPercent% complete',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.activity});

  final SampleActivityItem activity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: activity.iconColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(activity.icon, size: 18, color: activity.iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  activity.subtitle,
                  style: const TextStyle(
                    fontSize: 12.5,
                    color: AppTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            activity.timeAgo,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: AppTheme.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
