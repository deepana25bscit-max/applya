import 'package:flutter/material.dart';

/// Category definition for the Government Services directory.
class ServiceCategoryInfo {
  const ServiceCategoryInfo({
    required this.id,
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.subtitle,
  });

  final String id;
  final String title;
  final IconData icon;
  final Color accentColor;
  final String subtitle;
}

/// Sample government service entry used on the Services tab.
class CatalogServiceItem {
  const CatalogServiceItem({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.department,
    required this.estimatedTime,
    required this.feeLabel,
    required this.description,
    required this.requiredDocs,
    required this.icon,
  });

  final String id;
  final String categoryId;
  final String title;
  final String department;
  final String estimatedTime;
  final String feeLabel;
  final String description;
  final List<String> requiredDocs;
  final IconData icon;
}

/// Offline sample catalog containing the 5 APPLYA government service categories.
class ServiceCatalog {
  ServiceCatalog._();

  static const List<ServiceCategoryInfo> categories = [
    ServiceCategoryInfo(
      id: 'identity',
      title: 'Identity',
      icon: Icons.badge_outlined,
      accentColor: Color(0xFF1D4ED8),
      subtitle: 'ID cards & updates',
    ),
    ServiceCategoryInfo(
      id: 'certificates',
      title: 'Certificates',
      icon: Icons.verified_outlined,
      accentColor: Color(0xFF0369A1),
      subtitle: 'Official records',
    ),
    ServiceCategoryInfo(
      id: 'education',
      title: 'Education',
      icon: Icons.school_outlined,
      accentColor: Color(0xFF2563EB),
      subtitle: 'Scholarships & exams',
    ),
    ServiceCategoryInfo(
      id: 'employment',
      title: 'Employment',
      icon: Icons.work_outline_rounded,
      accentColor: Color(0xFF1E40AF),
      subtitle: 'Jobs & skill programs',
    ),
    ServiceCategoryInfo(
      id: 'welfare',
      title: 'Welfare',
      icon: Icons.volunteer_activism_outlined,
      accentColor: Color(0xFF0284C7),
      subtitle: 'Support & schemes',
    ),
  ];

  static const List<CatalogServiceItem> services = [
    // Identity
    CatalogServiceItem(
      id: 'passport',
      categoryId: 'identity',
      title: 'Passport Application',
      department: 'Passport Seva',
      estimatedTime: '7–14 days',
      feeLabel: '₹1,500',
      icon: Icons.public_rounded,
      description: 'Apply for a fresh passport or renew an expiring one.',
      requiredDocs: [
        'Proof of Identity',
        'Proof of Address',
        'Date of Birth Proof',
        'Passport-size Photograph',
      ],
    ),
    CatalogServiceItem(
      id: 'aadhaar_update',
      categoryId: 'identity',
      title: 'Aadhaar Details Update',
      department: 'UIDAI',
      estimatedTime: '3–7 days',
      feeLabel: '₹50',
      icon: Icons.fingerprint_rounded,
      description: 'Update address, name spelling, or mobile number details.',
      requiredDocs: [
        'Existing Aadhaar Reference',
        'Valid Address Proof',
        'Supporting ID Document',
      ],
    ),
    CatalogServiceItem(
      id: 'pan_card',
      categoryId: 'identity',
      title: 'PAN Card Services',
      department: 'Income Tax Department',
      estimatedTime: '5–10 days',
      feeLabel: '₹107',
      icon: Icons.credit_card_outlined,
      description: 'Request a new PAN card or apply for details correction.',
      requiredDocs: [
        'Identity Proof',
        'Address Proof',
        'Date of Birth Proof',
        'Recent Photograph',
      ],
    ),

    // Certificates
    CatalogServiceItem(
      id: 'birth_cert',
      categoryId: 'certificates',
      title: 'Birth Certificate',
      department: 'Municipal Office',
      estimatedTime: '5–10 days',
      feeLabel: '₹20–₹100',
      icon: Icons.description_outlined,
      description: 'Apply for a verified digital or printed birth certificate.',
      requiredDocs: [
        'Hospital Discharge Summary',
        'Parents Identity Proof',
        'Address Proof',
      ],
    ),
    CatalogServiceItem(
      id: 'income_cert',
      categoryId: 'certificates',
      title: 'Income Certificate',
      department: 'Revenue Department',
      estimatedTime: '7–15 days',
      feeLabel: '₹0–₹60',
      icon: Icons.receipt_long_outlined,
      description: 'Obtain an official household income certificate.',
      requiredDocs: [
        'Address Proof',
        'Salary / Income Proof',
        'Family Card Copy',
        'Self Declaration Form',
      ],
    ),
    CatalogServiceItem(
      id: 'community_cert',
      categoryId: 'certificates',
      title: 'Community Certificate',
      department: 'Taluk / Revenue Office',
      estimatedTime: '10–15 days',
      feeLabel: '₹0–₹60',
      icon: Icons.workspace_premium_outlined,
      description: 'Request a community or caste certificate for official use.',
      requiredDocs: [
        'Address Proof',
        'Parent Community Certificate',
        'School Transfer Certificate',
      ],
    ),

    // Education
    CatalogServiceItem(
      id: 'scholarship',
      categoryId: 'education',
      title: 'Student Scholarship',
      department: 'Education Department',
      estimatedTime: '15–30 days',
      feeLabel: 'Free',
      icon: Icons.school_outlined,
      description: 'Discover and prepare documents for merit or aid scholarships.',
      requiredDocs: [
        'Institution Bonafide Certificate',
        'Previous Marksheet',
        'Income Certificate',
        'Bank Account Details',
      ],
    ),
    CatalogServiceItem(
      id: 'transcript_verify',
      categoryId: 'education',
      title: 'Certificate Verification',
      department: 'Academic Board',
      estimatedTime: '7–20 days',
      feeLabel: '₹150–₹500',
      icon: Icons.fact_check_outlined,
      description: 'Apply for official verification of educational transcripts.',
      requiredDocs: [
        'Original Marksheet Copy',
        'Application Request Form',
        'Identity Proof',
      ],
    ),
    CatalogServiceItem(
      id: 'exam_concession',
      categoryId: 'education',
      title: 'Exam Fee Concession',
      department: 'State Education Portal',
      estimatedTime: '7–14 days',
      feeLabel: 'Free',
      icon: Icons.menu_book_outlined,
      description: 'Check eligibility and paperwork for student fee waivers.',
      requiredDocs: [
        'Student ID Card',
        'Income Certificate',
        'Institution Forwarding Letter',
      ],
    ),

    // Employment
    CatalogServiceItem(
      id: 'emp_exchange',
      categoryId: 'employment',
      title: 'Employment Registration',
      department: 'Labour & Employment',
      estimatedTime: '3–7 days',
      feeLabel: 'Free',
      icon: Icons.work_outline_rounded,
      description: 'Register or renew your profile at the employment office.',
      requiredDocs: [
        'Educational Qualification Proof',
        'Identity Proof',
        'Address Proof',
        'Recent Photograph',
      ],
    ),
    CatalogServiceItem(
      id: 'skill_training',
      categoryId: 'employment',
      title: 'Skill Development Enrollment',
      department: 'Skill Mission',
      estimatedTime: '5–10 days',
      feeLabel: 'Free',
      icon: Icons.engineering_outlined,
      description: 'Apply for government-backed vocational and IT training.',
      requiredDocs: [
        'Identity Proof',
        'Education Certificate',
        'Passport-size Photograph',
      ],
    ),
    CatalogServiceItem(
      id: 'self_employment',
      categoryId: 'employment',
      title: 'Self-Employment Loan Support',
      department: 'MSME Support Cell',
      estimatedTime: '14–30 days',
      feeLabel: 'Varies',
      icon: Icons.storefront_outlined,
      description: 'Prepare documents for small-business credit assistance.',
      requiredDocs: [
        'Project / Business Summary',
        'Identity & Address Proof',
        'Bank Statement',
      ],
    ),

    // Welfare
    CatalogServiceItem(
      id: 'ration_card',
      categoryId: 'welfare',
      title: 'Ration Card Services',
      department: 'Civil Supplies',
      estimatedTime: '10–21 days',
      feeLabel: '₹0–₹50',
      icon: Icons.family_restroom_outlined,
      description: 'Apply for a new ration card or add/update family members.',
      requiredDocs: [
        'Address Proof',
        'Family Member IDs',
        'Head of Family Photograph',
      ],
    ),
    CatalogServiceItem(
      id: 'health_card',
      categoryId: 'welfare',
      title: 'Health Insurance Card',
      department: 'Health & Family Welfare',
      estimatedTime: '5–14 days',
      feeLabel: 'Free',
      icon: Icons.health_and_safety_outlined,
      description: 'Check requirements for public family health coverage cards.',
      requiredDocs: [
        'Family / Ration Card',
        'Identity Proof',
        'Mobile Number Reference',
      ],
    ),
    CatalogServiceItem(
      id: 'senior_pension',
      categoryId: 'welfare',
      title: 'Senior Citizen Assistance',
      department: 'Social Welfare',
      estimatedTime: '15–30 days',
      feeLabel: 'Free',
      icon: Icons.volunteer_activism_outlined,
      description: 'Review paperwork for senior citizen cards and pension aid.',
      requiredDocs: [
        'Age Proof',
        'Address Proof',
        'Bank Account Reference',
        'Recent Photograph',
      ],
    ),
  ];

  static ServiceCategoryInfo categoryById(String id) {
    return categories.firstWhere((c) => c.id == id);
  }

  static int serviceCountForCategory(String categoryId) {
    return services.where((s) => s.categoryId == categoryId).length;
  }
}
