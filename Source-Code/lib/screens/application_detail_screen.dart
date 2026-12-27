import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

/// A single step inside the application progress timeline.
class ApplicationTimelineStep {
  const ApplicationTimelineStep({
    required this.title,
    required this.description,
    required this.dateLabel,
    required this.isCompleted,
    this.isCurrent = false,
    this.isRejected = false,
  });

  final String title;
  final String description;
  final String dateLabel;
  final bool isCompleted;
  final bool isCurrent;
  final bool isRejected;
}

/// Complete sample details passed to [ApplicationDetailScreen].
class ApplicationDetailData {
  const ApplicationDetailData({
    required this.serviceName,
    required this.applicationNumber,
    required this.submissionDate,
    required this.department,
    required this.statusLabel,
    required this.statusBackgroundColor,
    required this.statusForegroundColor,
    required this.remarks,
    required this.submittedDocuments,
    required this.timeline,
  });

  final String serviceName;
  final String applicationNumber;
  final String submissionDate;
  final String department;
  final String statusLabel;
  final Color statusBackgroundColor;
  final Color statusForegroundColor;
  final String remarks;
  final List<String> submittedDocuments;
  final List<ApplicationTimelineStep> timeline;
}

/// Detailed view of a single government service application.
class ApplicationDetailScreen extends StatelessWidget {
  const ApplicationDetailScreen({
    super.key,
    required this.application,
  });

  final ApplicationDetailData application;

  @override
  Widget build(BuildContext context) {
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
          'Application Details',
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
                  _SummaryHeaderCard(application: application),
                  const SizedBox(height: 18),
                  _SubmittedDocumentsCard(
                    documents: application.submittedDocuments,
                  ),
                  const SizedBox(height: 18),
                  _TimelineCard(steps: application.timeline),
                  const SizedBox(height: 18),
                  OutlinedButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.arrow_back_rounded, size: 18),
                    label: const Text('Back to My Applications'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.primaryBlue,
                      backgroundColor: AppTheme.surfaceWhite,
                      side: const BorderSide(color: AppTheme.primaryBlue),
                      minimumSize: const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryHeaderCard extends StatelessWidget {
  const _SummaryHeaderCard({required this.application});

  final ApplicationDetailData application;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.borderBlue),
        boxShadow: [
          BoxShadow(
            color: AppTheme.deepBlue.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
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
                      application.serviceName,
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      application.department,
                      style: const TextStyle(
                        fontSize: 13.5,
                        color: AppTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              StatusBadge(
                label: application.statusLabel,
                backgroundColor: application.statusBackgroundColor,
                foregroundColor: application.statusForegroundColor,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppTheme.softBlue,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.borderBlue),
            ),
            child: Column(
              children: [
                _InfoPairRow(
                  label: 'Application No.',
                  value: application.applicationNumber,
                ),
                const SizedBox(height: 8),
                _InfoPairRow(
                  label: 'Submission Date',
                  value: application.submissionDate,
                ),
                const SizedBox(height: 8),
                _InfoPairRow(
                  label: 'Current Status',
                  value: application.statusLabel,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Remarks',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            application.remarks,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}

class _InfoPairRow extends StatelessWidget {
  const _InfoPairRow({required this.label, required this.value});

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
              fontWeight: FontWeight.w500,
              color: AppTheme.textMuted,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
      ],
    );
  }
}

class _SubmittedDocumentsCard extends StatelessWidget {
  const _SubmittedDocumentsCard({required this.documents});

  final List<String> documents;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.borderBlue),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(title: 'Submitted Documents (${documents.length})'),
          const SizedBox(height: 12),
          for (int i = 0; i < documents.length; i++) ...[
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppTheme.softBlue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.description_outlined,
                    size: 18,
                    color: AppTheme.primaryBlue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    documents[i],
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                ),
                const Icon(
                  Icons.check_circle_rounded,
                  size: 18,
                  color: Color(0xFF16A34A),
                ),
              ],
            ),
            if (i < documents.length - 1)
              const Divider(
                height: 18,
                indent: 46,
                color: AppTheme.borderBlue,
              ),
          ],
        ],
      ),
    );
  }
}

class _TimelineCard extends StatelessWidget {
  const _TimelineCard({required this.steps});

  final List<ApplicationTimelineStep> steps;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.borderBlue),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Application Progress Timeline'),
          const SizedBox(height: 16),
          for (int i = 0; i < steps.length; i++)
            _TimelineStepRow(
              step: steps[i],
              isLast: i == steps.length - 1,
            ),
        ],
      ),
    );
  }
}

class _TimelineStepRow extends StatelessWidget {
  const _TimelineStepRow({
    required this.step,
    required this.isLast,
  });

  final ApplicationTimelineStep step;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final Color dotColor;
    final IconData iconData;
    if (step.isRejected) {
      dotColor = const Color(0xFFDC2626);
      iconData = Icons.close_rounded;
    } else if (step.isCompleted) {
      dotColor = const Color(0xFF16A34A);
      iconData = Icons.check_rounded;
    } else if (step.isCurrent) {
      dotColor = AppTheme.primaryBlue;
      iconData = Icons.hourglass_top_rounded;
    } else {
      dotColor = AppTheme.borderNeutral;
      iconData = Icons.circle_outlined;
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 32,
            child: Column(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: step.isCompleted || step.isCurrent || step.isRejected
                        ? dotColor
                        : AppTheme.fieldFill,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: dotColor,
                      width: 1.5,
                    ),
                  ),
                  child: Icon(
                    iconData,
                    size: 14,
                    color: step.isCompleted || step.isCurrent || step.isRejected
                        ? Colors.white
                        : AppTheme.textMuted,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      color: step.isCompleted
                          ? const Color(0xFFBBF7D0)
                          : AppTheme.borderBlue,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          step.title,
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: step.isRejected
                                ? const Color(0xFF991B1B)
                                : AppTheme.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        step.dateLabel,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.textMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    step.description,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
