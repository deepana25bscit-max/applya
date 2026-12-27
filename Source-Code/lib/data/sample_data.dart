import 'package:flutter/material.dart';

/// Status categories used for sample applications in the dashboard.
enum SampleApplicationStatus {
  approved,
  underReview,
  pendingDocs,
  submitted,
}

extension SampleApplicationStatusX on SampleApplicationStatus {
  String get label {
    switch (this) {
      case SampleApplicationStatus.approved:
        return 'Approved';
      case SampleApplicationStatus.underReview:
        return 'Under Review';
      case SampleApplicationStatus.pendingDocs:
        return 'Pending Docs';
      case SampleApplicationStatus.submitted:
        return 'Submitted';
    }
  }

  Color get backgroundColor {
    switch (this) {
      case SampleApplicationStatus.approved:
        return const Color(0xFFDCFCE7);
      case SampleApplicationStatus.underReview:
        return const Color(0xFFDBEAFE);
      case SampleApplicationStatus.pendingDocs:
        return const Color(0xFFFEF3C7);
      case SampleApplicationStatus.submitted:
        return const Color(0xFFE0E7FF);
    }
  }

  Color get foregroundColor {
    switch (this) {
      case SampleApplicationStatus.approved:
        return const Color(0xFF166534);
      case SampleApplicationStatus.underReview:
        return const Color(0xFF1E40AF);
      case SampleApplicationStatus.pendingDocs:
        return const Color(0xFF92400E);
      case SampleApplicationStatus.submitted:
        return const Color(0xFF3730A3);
    }
  }
}

/// Sample government service item for quick access cards.
class SampleServiceItem {
  const SampleServiceItem({
    required this.id,
    required this.title,
    required this.category,
    required this.estimatedTime,
    required this.feeLabel,
    required this.icon,
    required this.accentColor,
    required this.description,
    required this.requiredDocs,
  });

  final String id;
  final String title;
  final String category;
  final String estimatedTime;
  final String feeLabel;
  final IconData icon;
  final Color accentColor;
  final String description;
  final List<String> requiredDocs;
}

/// Sample tracked application item for the dashboard preview.
class SampleApplicationItem {
  const SampleApplicationItem({
    required this.id,
    required this.title,
    required this.referenceNumber,
    required this.department,
    required this.status,
    required this.progress,
    required this.updatedLabel,
    required this.nextStep,
  });

  final String id;
  final String title;
  final String referenceNumber;
  final String department;
  final SampleApplicationStatus status;
  final double progress;
  final String updatedLabel;
  final String nextStep;
}

/// Sample activity log item displayed under Recent Activities.
class SampleActivityItem {
  const SampleActivityItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    required this.icon,
    required this.iconColor,
  });

  final String id;
  final String title;
  final String subtitle;
  final String timeAgo;
  final IconData icon;
  final Color iconColor;
}

/// Sample notification displayed when tapping the bell icon.
class SampleNotificationItem {
  const SampleNotificationItem({
    required this.id,
    required this.title,
    required this.message,
    required this.timeAgo,
    this.isUnread = false,
  });

  final String id;
  final String title;
  final String message;
  final String timeAgo;
  final bool isUnread;
}

/// Sample offline data used for the APPLYA dashboard UI preview.
class SampleData {
  SampleData._();

  static const String defaultUserName = 'Ananya';

  static const List<SampleServiceItem> quickServices = [
    SampleServiceItem(
      id: 'passport',
      title: 'Passport',
      category: 'Identity',
      estimatedTime: '7–14 days',
      feeLabel: '₹1,500',
      icon: Icons.public_rounded,
      accentColor: Color(0xFF1D4ED8),
      description: 'Apply for a fresh passport or renew an expiring one.',
      requiredDocs: [
        'Proof of Identity',
        'Proof of Address',
        'Birth / DOB Proof',
        'Recent Photograph',
      ],
    ),
    SampleServiceItem(
      id: 'pan',
      title: 'PAN Card',
      category: 'Tax & ID',
      estimatedTime: '5–10 days',
      feeLabel: '₹107',
      icon: Icons.badge_outlined,
      accentColor: Color(0xFF0369A1),
      description: 'Request a new PAN card or submit a details correction.',
      requiredDocs: [
        'Identity Proof',
        'Address Proof',
        'Date of Birth Proof',
        'Passport-size Photo',
      ],
    ),
    SampleServiceItem(
      id: 'dl',
      title: 'Driving License',
      category: 'Transport',
      estimatedTime: '10–21 days',
      feeLabel: '₹500',
      icon: Icons.directions_car_outlined,
      accentColor: Color(0xFF2563EB),
      description: 'Book a learner or permanent driving license application.',
      requiredDocs: [
        'Age Proof',
        'Address Proof',
        'Medical Form (if applicable)',
        'Photograph & Signature',
      ],
    ),
    SampleServiceItem(
      id: 'aadhaar',
      title: 'Aadhaar Update',
      category: 'Identity',
      estimatedTime: '3–7 days',
      feeLabel: '₹50',
      icon: Icons.fingerprint_rounded,
      accentColor: Color(0xFF1E40AF),
      description: 'Update address, mobile number, or demographic details.',
      requiredDocs: [
        'Existing Aadhaar Reference',
        'Valid Address Proof',
        'Supporting ID Document',
      ],
    ),
    SampleServiceItem(
      id: 'birth_cert',
      title: 'Birth Certificate',
      category: 'Certificates',
      estimatedTime: '5–10 days',
      feeLabel: '₹20–₹100',
      icon: Icons.description_outlined,
      accentColor: Color(0xFF0284C7),
      description: 'Obtain an official digital or printed birth certificate.',
      requiredDocs: [
        'Hospital Discharge Summary',
        'Parents Identity Proof',
        'Address Proof',
      ],
    ),
    SampleServiceItem(
      id: 'income_cert',
      title: 'Income Certificate',
      category: 'Certificates',
      estimatedTime: '7–15 days',
      feeLabel: '₹0–₹60',
      icon: Icons.receipt_long_outlined,
      accentColor: Color(0xFF1D4ED8),
      description: 'Apply for an official household income certificate.',
      requiredDocs: [
        'Address Proof',
        'Salary / Income Proof',
        'Family Card Copy',
        'Self Declaration Form',
      ],
    ),
  ];

  static const List<SampleApplicationItem> myApplications = [
    SampleApplicationItem(
      id: 'app-1',
      title: 'Passport Renewal',
      referenceNumber: 'APP-2026-0418',
      department: 'Passport Seva',
      status: SampleApplicationStatus.underReview,
      progress: 0.72,
      updatedLabel: 'Updated 2 hours ago',
      nextStep: 'Await verification message and schedule slot if requested.',
    ),
    SampleApplicationItem(
      id: 'app-2',
      title: 'Income Certificate',
      referenceNumber: 'APP-2026-0392',
      department: 'Revenue Department',
      status: SampleApplicationStatus.pendingDocs,
      progress: 0.45,
      updatedLabel: 'Updated yesterday',
      nextStep: 'Prepare the self-declaration form and address proof copy.',
    ),
    SampleApplicationItem(
      id: 'app-3',
      title: 'PAN Card Correction',
      referenceNumber: 'APP-2026-0351',
      department: 'Income Tax Portal',
      status: SampleApplicationStatus.approved,
      progress: 1.0,
      updatedLabel: 'Approved 3 days ago',
      nextStep: 'Download and store the acknowledgment summary safely.',
    ),
    SampleApplicationItem(
      id: 'app-4',
      title: 'Driving License Renewal',
      referenceNumber: 'APP-2026-0327',
      department: 'Transport Department',
      status: SampleApplicationStatus.submitted,
      progress: 0.6,
      updatedLabel: 'Submitted 5 days ago',
      nextStep: 'Keep your existing license handy for verification.',
    ),
  ];

  static const List<SampleActivityItem> recentActivities = [
    SampleActivityItem(
      id: 'act-1',
      title: 'Passport Renewal moved to Under Review',
      subtitle: 'Reference APP-2026-0418 status updated',
      timeAgo: '2h ago',
      icon: Icons.hourglass_top_rounded,
      iconColor: Color(0xFF1D4ED8),
    ),
    SampleActivityItem(
      id: 'act-2',
      title: 'Document checklist reminder',
      subtitle: '1 item pending for Income Certificate',
      timeAgo: '1d ago',
      icon: Icons.checklist_rounded,
      iconColor: Color(0xFFD97706),
    ),
    SampleActivityItem(
      id: 'act-3',
      title: 'PAN Card Correction approved',
      subtitle: 'Reference APP-2026-0351 marked complete',
      timeAgo: '3d ago',
      icon: Icons.check_circle_outline_rounded,
      iconColor: Color(0xFF16A34A),
    ),
    SampleActivityItem(
      id: 'act-4',
      title: 'New application submitted',
      subtitle: 'Driving License Renewal logged offline',
      timeAgo: '5d ago',
      icon: Icons.upload_file_outlined,
      iconColor: Color(0xFF4F46E5),
    ),
  ];

  static const List<SampleNotificationItem> notifications = [
    SampleNotificationItem(
      id: 'n-1',
      title: 'Document reminder',
      message: 'Income Certificate still needs a self-declaration copy.',
      timeAgo: '2h ago',
      isUnread: true,
    ),
    SampleNotificationItem(
      id: 'n-2',
      title: 'Status changed',
      message: 'Passport Renewal (APP-2026-0418) is now Under Review.',
      timeAgo: '1d ago',
      isUnread: true,
    ),
    SampleNotificationItem(
      id: 'n-3',
      title: 'Application approved',
      message: 'PAN Card Correction (APP-2026-0351) was approved.',
      timeAgo: '3d ago',
    ),
  ];
}
