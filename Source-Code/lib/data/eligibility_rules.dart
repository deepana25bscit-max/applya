/// Sample eligibility input entered by a user.
class EligibilityInput {
  const EligibilityInput({
    required this.age,
    required this.education,
    required this.annualIncome,
    required this.state,
  });

  final int age;
  final String education;
  final int annualIncome;
  final String state;
}

/// Sample result item for one government service rule.
/// Clearly for demonstration only — not an official government decision.
class EligibilityResultItem {
  const EligibilityResultItem({
    required this.title,
    required this.category,
    required this.isMatch,
    required this.reason,
  });

  final String title;
  final String category;
  final bool isMatch;
  final String reason;
}

/// Dropdown options and sample rule evaluator for the Eligibility Checker.
class SampleEligibilityRules {
  SampleEligibilityRules._();

  static const List<String> educationOptions = [
    'High School',
    'Diploma',
    'Undergraduate',
    'Postgraduate',
    'Other',
  ];

  static const List<String> stateOptions = [
    'Andhra Pradesh',
    'Delhi',
    'Gujarat',
    'Karnataka',
    'Kerala',
    'Maharashtra',
    'Tamil Nadu',
    'Telangana',
    'Uttar Pradesh',
    'West Bengal',
    'Other',
  ];

  static List<EligibilityResultItem> evaluate(EligibilityInput input) {
    final isStudentEdu = input.education == 'High School' ||
        input.education == 'Diploma' ||
        input.education == 'Undergraduate' ||
        input.education == 'Postgraduate';

    final scholarshipMatch =
        input.age >= 15 && input.age <= 30 && input.annualIncome <= 300000 && isStudentEdu;

    final skillTrainingMatch = input.age >= 18 && input.age <= 45;

    final incomeCertMatch = input.age >= 18 && input.annualIncome <= 800000;

    final healthCardMatch = input.annualIncome <= 500000;

    final seniorAidMatch = input.age >= 60 && input.annualIncome <= 500000;

    return [
      EligibilityResultItem(
        title: 'Student Scholarship',
        category: 'Education',
        isMatch: scholarshipMatch,
        reason: scholarshipMatch
            ? 'Sample match for ${input.state}: age 15–30, enrolled-level education, and income up to ₹3,00,000.'
            : 'Sample rule expects age 15–30, High School–Postgraduate education, and income up to ₹3,00,000.',
      ),
      EligibilityResultItem(
        title: 'Skill Development Enrollment',
        category: 'Employment',
        isMatch: skillTrainingMatch,
        reason: skillTrainingMatch
            ? 'Sample match for ${input.state}: age falls within the 18–45 sample range.'
            : 'Sample rule expects age between 18 and 45.',
      ),
      EligibilityResultItem(
        title: 'Income Certificate',
        category: 'Certificates',
        isMatch: incomeCertMatch,
        reason: incomeCertMatch
            ? 'Sample match for ${input.state}: applicant is 18+ and annual income is within ₹8,00,000.'
            : 'Sample rule expects age 18+ and annual income up to ₹8,00,000.',
      ),
      EligibilityResultItem(
        title: 'Health Insurance Card',
        category: 'Welfare',
        isMatch: healthCardMatch,
        reason: healthCardMatch
            ? 'Sample match for ${input.state}: family income is within the ₹5,00,000 sample threshold.'
            : 'Sample rule expects annual family income up to ₹5,00,000.',
      ),
      EligibilityResultItem(
        title: 'Senior Citizen Assistance',
        category: 'Welfare',
        isMatch: seniorAidMatch,
        reason: seniorAidMatch
            ? 'Sample match for ${input.state}: age is 60+ and income is within ₹5,00,000.'
            : 'Sample rule expects age 60+ and annual family income up to ₹5,00,000.',
      ),
    ];
  }
}
