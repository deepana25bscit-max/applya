import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

/// Applications tab showing sample tracked applications with status filtering.
class ApplicationsScreen extends StatefulWidget {
  const ApplicationsScreen({super.key});

  @override
  State<ApplicationsScreen> createState() => _ApplicationsScreenState();
}

class _ApplicationsScreenState extends State<ApplicationsScreen> {
  SampleApplicationStatus? _selectedStatus;

  List<SampleApplicationItem> get _filteredApplications {
    if (_selectedStatus == null) {
      return SampleData.myApplications;
    }
    return SampleData.myApplications
        .where((app) => app.status == _selectedStatus)
        .toList();
  }

  void _showApplicationDetails(SampleApplicationItem app) {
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
                  const SizedBox(width: 8),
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
                  valueColor: AlwaysStoppedAnimation<Color>(
                    app.status == SampleApplicationStatus.approved
                        ? const Color(0xFF16A34A)
                        : AppTheme.primaryBlue,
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
                onPressed: () => Navigator.of(sheetContext).pop(),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final applications = _filteredApplications;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 960),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SectionHeader(title: 'Tracked Applications'),
              const SizedBox(height: 4),
              Text(
                'Filter your sample applications by current status.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 14),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _StatusFilterChip(
                      label: 'All',
                      selected: _selectedStatus == null,
                      onSelected: () {
                        setState(() {
                          _selectedStatus = null;
                        });
                      },
                    ),
                    ...SampleApplicationStatus.values.map(
                      (status) => _StatusFilterChip(
                        label: status.label,
                        selected: _selectedStatus == status,
                        onSelected: () {
                          setState(() {
                            _selectedStatus = status;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              if (applications.isEmpty)
                const EmptyStateView(
                  icon: Icons.assignment_outlined,
                  title: 'No applications found',
                  message: 'No sample applications match the selected status.',
                )
              else
                ...applications.map((app) {
                  final percent = (app.progress * 100).round();
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Material(
                      color: AppTheme.surfaceWhite,
                      borderRadius: BorderRadius.circular(18),
                      child: InkWell(
                        onTap: () => _showApplicationDetails(app),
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
                                    child: Text(
                                      app.title,
                                      style: const TextStyle(
                                        fontSize: 15.5,
                                        fontWeight: FontWeight.w700,
                                        color: AppTheme.textPrimary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  StatusBadge(
                                    label: app.status.label,
                                    backgroundColor: app.status.backgroundColor,
                                    foregroundColor: app.status.foregroundColor,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${app.department} • ${app.referenceNumber}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  color: AppTheme.textMuted,
                                ),
                              ),
                              const SizedBox(height: 12),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(999),
                                child: LinearProgressIndicator(
                                  value: app.progress,
                                  minHeight: 6,
                                  backgroundColor: AppTheme.borderBlue,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    app.status == SampleApplicationStatus.approved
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
                                      app.updatedLabel,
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
                                    '$percent% complete',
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
                    ),
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusFilterChip extends StatelessWidget {
  const _StatusFilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        selectedColor: const Color(0xFFDBEAFE),
        backgroundColor: AppTheme.surfaceWhite,
        side: BorderSide(
          color: selected ? AppTheme.primaryBlue : AppTheme.borderBlue,
        ),
        labelStyle: TextStyle(
          fontSize: 13,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          color: selected ? AppTheme.primaryBlue : AppTheme.textSecondary,
        ),
        onSelected: (_) => onSelected(),
      ),
    );
  }
}
