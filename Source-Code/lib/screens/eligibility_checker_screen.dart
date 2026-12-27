import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/eligibility_rules.dart';
import '../theme/app_theme.dart';
import '../widgets/primary_action_button.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

/// Sample Eligibility Checker screen for APPLYA.
/// Uses simple demo rules only — not official government decisions.
class EligibilityCheckerScreen extends StatefulWidget {
  const EligibilityCheckerScreen({super.key});

  @override
  State<EligibilityCheckerScreen> createState() =>
      _EligibilityCheckerScreenState();
}

class _EligibilityCheckerScreenState extends State<EligibilityCheckerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _ageController = TextEditingController();
  final _incomeController = TextEditingController();

  String? _selectedEducation;
  String? _selectedState;
  List<EligibilityResultItem>? _results;
  EligibilityInput? _lastInput;

  @override
  void dispose() {
    _ageController.dispose();
    _incomeController.dispose();
    super.dispose();
  }

  String? _validateAge(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'Please enter your age';
    }
    final age = int.tryParse(text);
    if (age == null || age < 1 || age > 120) {
      return 'Enter a valid age between 1 and 120';
    }
    return null;
  }

  String? _validateIncome(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'Please enter annual family income';
    }
    final income = int.tryParse(text);
    if (income == null || income < 0) {
      return 'Enter a valid non-negative amount';
    }
    return null;
  }

  void _checkEligibility() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final input = EligibilityInput(
      age: int.parse(_ageController.text.trim()),
      education: _selectedEducation!,
      annualIncome: int.parse(_incomeController.text.trim()),
      state: _selectedState!,
    );

    setState(() {
      _lastInput = input;
      _results = SampleEligibilityRules.evaluate(input);
    });
  }

  void _resetForm() {
    FocusScope.of(context).unfocus();
    _formKey.currentState?.reset();
    _ageController.clear();
    _incomeController.clear();
    setState(() {
      _selectedEducation = null;
      _selectedState = null;
      _lastInput = null;
      _results = null;
    });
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
          'Eligibility Checker',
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
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _SampleNoticeBanner(),
                  const SizedBox(height: 16),
                  _buildFormCard(context),
                  if (_results != null && _lastInput != null) ...[
                    const SizedBox(height: 22),
                    _ResultsSection(
                      input: _lastInput!,
                      results: _results!,
                    ),
                  ],
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.borderBlue),
        boxShadow: [
          BoxShadow(
            color: AppTheme.deepBlue.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Check your sample eligibility',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 6),
            Text(
              'Enter basic details below to see which sample services may fit.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            const _FieldLabel(text: 'Age'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(3),
              ],
              validator: _validateAge,
              decoration: const InputDecoration(
                hintText: 'Enter age (e.g. 22)',
                prefixIcon: Icon(
                  Icons.cake_outlined,
                  size: 20,
                  color: AppTheme.textMuted,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const _FieldLabel(text: 'Education'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _selectedEducation,
              isExpanded: true,
              hint: const Text('Select education level'),
              validator: (value) =>
                  value == null ? 'Please select your education level' : null,
              decoration: const InputDecoration(
                prefixIcon: Icon(
                  Icons.school_outlined,
                  size: 20,
                  color: AppTheme.textMuted,
                ),
              ),
              items: SampleEligibilityRules.educationOptions
                  .map(
                    (option) => DropdownMenuItem<String>(
                      value: option,
                      child: Text(option),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedEducation = value;
                });
              },
            ),
            const SizedBox(height: 16),
            const _FieldLabel(text: 'Annual family income (₹)'),
            const SizedBox(height: 8),
            TextFormField(
              controller: _incomeController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(9),
              ],
              validator: _validateIncome,
              decoration: const InputDecoration(
                hintText: 'Enter annual income (e.g. 250000)',
                prefixIcon: Icon(
                  Icons.currency_rupee_rounded,
                  size: 20,
                  color: AppTheme.textMuted,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const _FieldLabel(text: 'State'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _selectedState,
              isExpanded: true,
              hint: const Text('Select your state'),
              validator: (value) =>
                  value == null ? 'Please select your state' : null,
              decoration: const InputDecoration(
                prefixIcon: Icon(
                  Icons.location_on_outlined,
                  size: 20,
                  color: AppTheme.textMuted,
                ),
              ),
              items: SampleEligibilityRules.stateOptions
                  .map(
                    (option) => DropdownMenuItem<String>(
                      value: option,
                      child: Text(option),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedState = value;
                });
              },
            ),
            const SizedBox(height: 22),
            PrimaryActionButton(
              label: 'Check Eligibility',
              onPressed: _checkEligibility,
            ),
            const SizedBox(height: 8),
            Center(
              child: TextButton(
                onPressed: _resetForm,
                child: const Text('Reset form'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w600,
        color: AppTheme.textPrimary,
      ),
    );
  }
}

class _SampleNoticeBanner extends StatelessWidget {
  const _SampleNoticeBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFDBEAFE),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFBFDBFE)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 20,
            color: AppTheme.deepBlue,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Sample rules only — not real government eligibility decisions. '
              'Always verify final requirements on the official department portal.',
              style: TextStyle(
                fontSize: 12.5,
                height: 1.4,
                fontWeight: FontWeight.w500,
                color: AppTheme.deepBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultsSection extends StatelessWidget {
  const _ResultsSection({
    required this.input,
    required this.results,
  });

  final EligibilityInput input;
  final List<EligibilityResultItem> results;

  @override
  Widget build(BuildContext context) {
    final matchedCount = results.where((item) => item.isMatch).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(title: 'Sample Eligibility Result'),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppTheme.primaryBlue, AppTheme.deepBlue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$matchedCount of ${results.length} sample services may match',
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Based on Age ${input.age}, ${input.education}, '
                '₹${input.annualIncome} income, ${input.state}.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...results.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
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
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: const TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.category,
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
                        label: item.isMatch ? 'Likely Match' : 'Not Matched',
                        backgroundColor: item.isMatch
                            ? const Color(0xFFDCFCE7)
                            : const Color(0xFFFEF3C7),
                        foregroundColor: item.isMatch
                            ? const Color(0xFF166534)
                            : const Color(0xFF92400E),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.reason,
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
        ),
      ],
    );
  }
}
