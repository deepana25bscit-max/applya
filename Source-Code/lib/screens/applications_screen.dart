import 'package:flutter/material.dart';

import '../models/application_record.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';
import 'application_detail_screen.dart';

/// Filter options for the My Applications screen.
enum ApplicationFilter {
  all,
  pending,
  approved,
  rejected,
}

extension ApplicationFilterX on ApplicationFilter {
  String get label {
    switch (this) {
      case ApplicationFilter.all:
        return 'All';
      case ApplicationFilter.pending:
        return 'Pending';
      case ApplicationFilter.approved:
        return 'Approved';
      case ApplicationFilter.rejected:
        return 'Rejected';
    }
  }
}

extension _ApplicationRecordDetailMapper on ApplicationRecord {
  ApplicationDetailData toDetailData() {
    return ApplicationDetailData(
      serviceName: serviceName,
      applicationNumber: applicationNumber,
      submissionDate: submissionDate,
      department: department,
      statusLabel: status.label,
      statusBackgroundColor: status.backgroundColor,
      statusForegroundColor: status.foregroundColor,
      remarks: remarks,
      submittedDocuments: submittedDocuments,
      timeline: timeline
          .map(
            (step) => ApplicationTimelineStep(
              title: step.title,
              description: step.description,
              dateLabel: step.dateLabel,
              isCompleted: step.isCompleted,
              isCurrent: step.isCurrent,
              isRejected: step.isRejected,
            ),
          )
          .toList(),
    );
  }
}

/// My Applications screen showing application cards with
/// All, Pending, Approved, and Rejected filters, persisted locally.
class ApplicationsScreen extends StatefulWidget {
  const ApplicationsScreen({super.key});

  @override
  State<ApplicationsScreen> createState() => _ApplicationsScreenState();
}

class _ApplicationsScreenState extends State<ApplicationsScreen> {
  static const List<ApplicationRecord> _defaultApplications = [
    ApplicationRecord(
      serviceName: 'Passport Renewal',
      applicationNumber: 'APP-2026-0418',
      submissionDate: '12 Dec 2026',
      department: 'Passport Seva',
      status: ApplicationStatusType.pending,
      remarks: 'Documents received and currently under verification.',
      submittedDocuments: [
        'Proof of Identity',
        'Proof of Address',
        'Existing Passport Copy',
        'Recent Photograph',
      ],
      timeline: [
        ApplicationTimelineRecord(
          title: 'Application Submitted',
          description: 'Form and fee reference submitted online.',
          dateLabel: '12 Dec 2026',
          isCompleted: true,
        ),
        ApplicationTimelineRecord(
          title: 'Documents Verified',
          description: 'Initial document screening completed.',
          dateLabel: '14 Dec 2026',
          isCompleted: true,
        ),
        ApplicationTimelineRecord(
          title: 'Under Officer Review',
          description: 'Waiting for final verification confirmation.',
          dateLabel: 'In progress',
          isCompleted: false,
          isCurrent: true,
        ),
        ApplicationTimelineRecord(
          title: 'Approval & Dispatch',
          description: 'Final decision and dispatch tracking.',
          dateLabel: 'Pending',
          isCompleted: false,
        ),
      ],
    ),
    ApplicationRecord(
      serviceName: 'Income Certificate',
      applicationNumber: 'APP-2026-0392',
      submissionDate: '08 Dec 2026',
      department: 'Revenue Department',
      status: ApplicationStatusType.pending,
      remarks: 'Initial screening completed; pending final officer review.',
      submittedDocuments: [
        'Address Proof',
        'Salary / Income Proof',
        'Family Card Copy',
        'Self Declaration Form',
      ],
      timeline: [
        ApplicationTimelineRecord(
          title: 'Application Submitted',
          description: 'Submitted with supporting income records.',
          dateLabel: '08 Dec 2026',
          isCompleted: true,
        ),
        ApplicationTimelineRecord(
          title: 'Field Verification',
          description: 'Awaiting local revenue office confirmation.',
          dateLabel: 'In progress',
          isCompleted: false,
          isCurrent: true,
        ),
        ApplicationTimelineRecord(
          title: 'Certificate Issued',
          description: 'Digital certificate available for download.',
          dateLabel: 'Pending',
          isCompleted: false,
        ),
      ],
    ),
    ApplicationRecord(
      serviceName: 'PAN Card Correction',
      applicationNumber: 'APP-2026-0351',
      submissionDate: '02 Dec 2026',
      department: 'Income Tax Department',
      status: ApplicationStatusType.approved,
      remarks: 'Details updated and digital acknowledgment generated.',
      submittedDocuments: [
        'Identity Proof',
        'Date of Birth Proof',
        'Passport-size Photograph',
      ],
      timeline: [
        ApplicationTimelineRecord(
          title: 'Application Submitted',
          description: 'Correction request recorded with reference ID.',
          dateLabel: '02 Dec 2026',
          isCompleted: true,
        ),
        ApplicationTimelineRecord(
          title: 'Verification Completed',
          description: 'Submitted details matched official records.',
          dateLabel: '05 Dec 2026',
          isCompleted: true,
        ),
        ApplicationTimelineRecord(
          title: 'Application Approved',
          description: 'Updated PAN acknowledgment is ready.',
          dateLabel: '09 Dec 2026',
          isCompleted: true,
        ),
      ],
    ),
    ApplicationRecord(
      serviceName: 'Driving License Renewal',
      applicationNumber: 'APP-2026-0327',
      submissionDate: '25 Nov 2026',
      department: 'Transport Department',
      status: ApplicationStatusType.approved,
      remarks: 'Renewal approved and dispatched for printing.',
      submittedDocuments: [
        'Existing Driving License Copy',
        'Address Proof',
        'Medical Form',
        'Photograph & Signature',
      ],
      timeline: [
        ApplicationTimelineRecord(
          title: 'Application Submitted',
          description: 'Renewal request registered at transport office.',
          dateLabel: '25 Nov 2026',
          isCompleted: true,
        ),
        ApplicationTimelineRecord(
          title: 'Document & Slot Check',
          description: 'All documents accepted for renewal.',
          dateLabel: '28 Nov 2026',
          isCompleted: true,
        ),
        ApplicationTimelineRecord(
          title: 'License Approved',
          description: 'Renewal approved and sent for printing.',
          dateLabel: '03 Dec 2026',
          isCompleted: true,
        ),
      ],
    ),
    ApplicationRecord(
      serviceName: 'Community Certificate',
      applicationNumber: 'APP-2026-0294',
      submissionDate: '18 Nov 2026',
      department: 'Taluk / Revenue Office',
      status: ApplicationStatusType.rejected,
      remarks: 'Address proof copy was unclear and could not be verified.',
      submittedDocuments: [
        'Address Proof',
        'Parent Community Certificate',
        'School Transfer Certificate',
      ],
      timeline: [
        ApplicationTimelineRecord(
          title: 'Application Submitted',
          description: 'Request submitted to Taluk revenue desk.',
          dateLabel: '18 Nov 2026',
          isCompleted: true,
        ),
        ApplicationTimelineRecord(
          title: 'Document Verification',
          description: 'Address proof image was unreadable.',
          dateLabel: '22 Nov 2026',
          isCompleted: true,
        ),
        ApplicationTimelineRecord(
          title: 'Application Rejected',
          description: 'Re-submit with a clear scanned address proof.',
          dateLabel: '24 Nov 2026',
          isCompleted: false,
          isRejected: true,
        ),
      ],
    ),
  ];

  List<ApplicationRecord> _applications =
      List<ApplicationRecord>.from(_defaultApplications);
  ApplicationFilter _selectedFilter = ApplicationFilter.all;

  @override
  void initState() {
    super.initState();
    _loadApplications();
  }

  Future<void> _loadApplications() async {
    final saved = await StorageService.loadApplications();
    if (saved == null) {
      await StorageService.saveApplications(_defaultApplications);
      return;
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _applications = saved;
    });
  }

  List<ApplicationRecord> get _filteredApplications {
    switch (_selectedFilter) {
      case ApplicationFilter.all:
        return _applications;
      case ApplicationFilter.pending:
        return _applications
            .where((app) => app.status == ApplicationStatusType.pending)
            .toList();
      case ApplicationFilter.approved:
        return _applications
            .where((app) => app.status == ApplicationStatusType.approved)
            .toList();
      case ApplicationFilter.rejected:
        return _applications
            .where((app) => app.status == ApplicationStatusType.rejected)
            .toList();
    }
  }

  void _openApplicationDetails(ApplicationRecord app) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ApplicationDetailScreen(
          application: app.toDetailData(),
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
                'Review your submitted applications and filter by status.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 14),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: ApplicationFilter.values.map((filter) {
                    return _StatusFilterChip(
                      label: filter.label,
                      selected: _selectedFilter == filter,
                      onSelected: () {
                        setState(() {
                          _selectedFilter = filter;
                        });
                      },
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),
              if (applications.isEmpty)
                EmptyStateView(
                  icon: Icons.assignment_outlined,
                  title: 'No applications found',
                  message: 'No sample applications match the selected filter.',
                  actionLabel: 'Show all',
                  onAction: () {
                    setState(() {
                      _selectedFilter = ApplicationFilter.all;
                    });
                  },
                )
              else
                ...applications.map(
                  (app) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _ApplicationCard(
                      application: app,
                      onViewDetails: () => _openApplicationDetails(app),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ApplicationCard extends StatelessWidget {
  const _ApplicationCard({
    required this.application,
    required this.onViewDetails,
  });

  final ApplicationRecord application;
  final VoidCallback onViewDetails;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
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
                  application.serviceName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.textPrimary,
                  ),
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
          _DetailInfoRow(
            label: 'Application No.',
            value: application.applicationNumber,
          ),
          const SizedBox(height: 6),
          _DetailInfoRow(
            label: 'Submission Date',
            value: application.submissionDate,
          ),
          const SizedBox(height: 14),
          const Divider(height: 1, color: AppTheme.borderBlue),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: OutlinedButton.icon(
              onPressed: onViewDetails,
              icon: const Icon(Icons.visibility_outlined, size: 18),
              label: const Text('View Details'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.primaryBlue,
                side: const BorderSide(color: AppTheme.borderBlue),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailInfoRow extends StatelessWidget {
  const _DetailInfoRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: AppTheme.textMuted,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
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
