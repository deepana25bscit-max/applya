import 'package:flutter/material.dart';

/// High-level status for locally persisted application records.
enum ApplicationStatusType {
  pending,
  approved,
  rejected,
}

extension ApplicationStatusTypeX on ApplicationStatusType {
  String get label {
    switch (this) {
      case ApplicationStatusType.pending:
        return 'Pending';
      case ApplicationStatusType.approved:
        return 'Approved';
      case ApplicationStatusType.rejected:
        return 'Rejected';
    }
  }

  Color get backgroundColor {
    switch (this) {
      case ApplicationStatusType.pending:
        return const Color(0xFFFEF3C7);
      case ApplicationStatusType.approved:
        return const Color(0xFFDCFCE7);
      case ApplicationStatusType.rejected:
        return const Color(0xFFFEE2E2);
    }
  }

  Color get foregroundColor {
    switch (this) {
      case ApplicationStatusType.pending:
        return const Color(0xFF92400E);
      case ApplicationStatusType.approved:
        return const Color(0xFF166534);
      case ApplicationStatusType.rejected:
        return const Color(0xFF991B1B);
    }
  }
}

/// Serializable timeline step stored inside [ApplicationRecord].
class ApplicationTimelineRecord {
  const ApplicationTimelineRecord({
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

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'dateLabel': dateLabel,
      'isCompleted': isCompleted,
      'isCurrent': isCurrent,
      'isRejected': isRejected,
    };
  }

  factory ApplicationTimelineRecord.fromJson(Map<String, dynamic> json) {
    return ApplicationTimelineRecord(
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      dateLabel: json['dateLabel'] as String? ?? '',
      isCompleted: json['isCompleted'] as bool? ?? false,
      isCurrent: json['isCurrent'] as bool? ?? false,
      isRejected: json['isRejected'] as bool? ?? false,
    );
  }
}

/// Serializable application record persisted locally with shared_preferences.
class ApplicationRecord {
  const ApplicationRecord({
    required this.serviceName,
    required this.applicationNumber,
    required this.submissionDate,
    required this.department,
    required this.status,
    required this.remarks,
    required this.submittedDocuments,
    required this.timeline,
  });

  final String serviceName;
  final String applicationNumber;
  final String submissionDate;
  final String department;
  final ApplicationStatusType status;
  final String remarks;
  final List<String> submittedDocuments;
  final List<ApplicationTimelineRecord> timeline;

  Map<String, dynamic> toJson() {
    return {
      'serviceName': serviceName,
      'applicationNumber': applicationNumber,
      'submissionDate': submissionDate,
      'department': department,
      'status': status.name,
      'remarks': remarks,
      'submittedDocuments': submittedDocuments,
      'timeline': timeline.map((step) => step.toJson()).toList(),
    };
  }

  factory ApplicationRecord.fromJson(Map<String, dynamic> json) {
    final statusName = json['status'] as String? ?? 'pending';
    final status = ApplicationStatusType.values.firstWhere(
      (value) => value.name == statusName,
      orElse: () => ApplicationStatusType.pending,
    );

    final rawDocs = json['submittedDocuments'] as List<dynamic>? ?? const [];
    final rawTimeline = json['timeline'] as List<dynamic>? ?? const [];

    return ApplicationRecord(
      serviceName: json['serviceName'] as String? ?? '',
      applicationNumber: json['applicationNumber'] as String? ?? '',
      submissionDate: json['submissionDate'] as String? ?? '',
      department: json['department'] as String? ?? '',
      status: status,
      remarks: json['remarks'] as String? ?? '',
      submittedDocuments: rawDocs.map((e) => e.toString()).toList(),
      timeline: rawTimeline
          .whereType<Map<String, dynamic>>()
          .map(ApplicationTimelineRecord.fromJson)
          .toList(),
    );
  }
}
