import 'package:flutter/material.dart';

import '../data/service_catalog.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/section_header.dart';
import '../widgets/status_badge.dart';

enum _ChecklistFilter { all, pending, completed }

/// Required Documents Checklist screen for a selected government service.
/// Checklist progress is saved locally using shared_preferences.
class DocumentChecklistScreen extends StatefulWidget {
  const DocumentChecklistScreen({
    super.key,
    this.initialService,
  });

  final CatalogServiceItem? initialService;

  @override
  State<DocumentChecklistScreen> createState() =>
      _DocumentChecklistScreenState();
}

class _DocumentChecklistScreenState extends State<DocumentChecklistScreen> {
  late CatalogServiceItem _selectedService;
  Set<String> _completedDocs = <String>{};
  _ChecklistFilter _filter = _ChecklistFilter.all;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _selectedService = widget.initialService ?? ServiceCatalog.services.first;
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    setState(() {
      _isLoading = true;
    });

    final saved =
        await StorageService.loadCompletedDocuments(_selectedService.id);
    final validDocs = _selectedService.requiredDocs.toSet();
    final cleaned = saved.intersection(validDocs);

    if (!mounted) {
      return;
    }

    setState(() {
      _completedDocs = cleaned;
      _isLoading = false;
    });
  }

  Future<void> _toggleDocument(String documentName) async {
    final updated = Set<String>.from(_completedDocs);
    if (updated.contains(documentName)) {
      updated.remove(documentName);
    } else {
      updated.add(documentName);
    }

    setState(() {
      _completedDocs = updated;
    });

    await StorageService.saveCompletedDocuments(_selectedService.id, updated);
  }

  Future<void> _selectService(CatalogServiceItem service) async {
    if (service.id == _selectedService.id) {
      return;
    }
    setState(() {
      _selectedService = service;
      _filter = _ChecklistFilter.all;
    });
    await _loadProgress();
  }

  Future<void> _resetChecklist() async {
    setState(() {
      _completedDocs = <String>{};
    });
    await StorageService.saveCompletedDocuments(
      _selectedService.id,
      _completedDocs,
    );
  }

  List<String> get _filteredDocuments {
    switch (_filter) {
      case _ChecklistFilter.all:
        return _selectedService.requiredDocs;
      case _ChecklistFilter.pending:
        return _selectedService.requiredDocs
            .where((doc) => !_completedDocs.contains(doc))
            .toList();
      case _ChecklistFilter.completed:
        return _selectedService.requiredDocs
            .where(_completedDocs.contains)
            .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final category = ServiceCatalog.categoryById(_selectedService.categoryId);
    final totalDocs = _selectedService.requiredDocs.length;
    final completedCount = _completedDocs.length;
    final pendingCount = totalDocs - completedCount;
    final progress = totalDocs == 0 ? 0.0 : completedCount / totalDocs;
    final visibleDocs = _filteredDocuments;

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
          'Documents Checklist',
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
                  _ServiceSelectorCard(
                    selectedService: _selectedService,
                    categoryTitle: category.title,
                    onChanged: (service) {
                      if (service != null) {
                        _selectService(service);
                      }
                    },
                  ),
                  const SizedBox(height: 16),
                  _ProgressSummaryCard(
                    serviceTitle: _selectedService.title,
                    completedCount: completedCount,
                    pendingCount: pendingCount,
                    totalCount: totalDocs,
                    progress: progress,
                  ),
                  const SizedBox(height: 20),
                  SectionHeader(
                    title: 'Required Documents',
                    actionLabel: completedCount > 0 ? 'Reset' : null,
                    onActionTap: completedCount > 0 ? _resetChecklist : null,
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _FilterChipItem(
                          label: 'All ($totalDocs)',
                          selected: _filter == _ChecklistFilter.all,
                          onSelected: () {
                            setState(() {
                              _filter = _ChecklistFilter.all;
                            });
                          },
                        ),
                        _FilterChipItem(
                          label: 'Pending ($pendingCount)',
                          selected: _filter == _ChecklistFilter.pending,
                          onSelected: () {
                            setState(() {
                              _filter = _ChecklistFilter.pending;
                            });
                          },
                        ),
                        _FilterChipItem(
                          label: 'Completed ($completedCount)',
                          selected: _filter == _ChecklistFilter.completed,
                          onSelected: () {
                            setState(() {
                              _filter = _ChecklistFilter.completed;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  if (_isLoading)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Column(
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 12),
                          Text(
                            'Loading checklist...',
                            style: TextStyle(
                              fontSize: 13.5,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    )
                  else if (visibleDocs.isEmpty)
                    EmptyStateView(
                      icon: _filter == _ChecklistFilter.pending
                          ? Icons.task_alt_rounded
                          : Icons.folder_open_outlined,
                      title: _filter == _ChecklistFilter.pending
                          ? 'All documents ready!'
                          : 'No completed documents yet',
                      message: _filter == _ChecklistFilter.pending
                          ? 'You have marked every required document as completed.'
                          : 'Check off documents as you gather them to save progress locally.',
                    )
                  else
                    ...visibleDocs.map(
                      (doc) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _DocumentChecklistTile(
                          documentName: doc,
                          isCompleted: _completedDocs.contains(doc),
                          onToggle: () => _toggleDocument(doc),
                        ),
                      ),
                    ),
                  const SizedBox(height: 10),
                  Text(
                    'Checklist progress is saved automatically on this device. '
                    'Requirements shown are sample guidance — verify final lists '
                    'with the official portal.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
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

class _ServiceSelectorCard extends StatelessWidget {
  const _ServiceSelectorCard({
    required this.selectedService,
    required this.categoryTitle,
    required this.onChanged,
  });

  final CatalogServiceItem selectedService;
  final String categoryTitle;
  final ValueChanged<CatalogServiceItem?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.borderBlue),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Selected service',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<CatalogServiceItem>(
            initialValue: selectedService,
            isExpanded: true,
            decoration: const InputDecoration(
              prefixIcon: Icon(
                Icons.assignment_outlined,
                size: 20,
                color: AppTheme.primaryBlue,
              ),
            ),
            items: ServiceCatalog.services
                .map(
                  (service) => DropdownMenuItem<CatalogServiceItem>(
                    value: service,
                    child: Text(
                      service.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                )
                .toList(),
            onChanged: onChanged,
          ),
          const SizedBox(height: 8),
          Text(
            '$categoryTitle • ${selectedService.department}',
            style: const TextStyle(
              fontSize: 12.5,
              color: AppTheme.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressSummaryCard extends StatelessWidget {
  const _ProgressSummaryCard({
    required this.serviceTitle,
    required this.completedCount,
    required this.pendingCount,
    required this.totalCount,
    required this.progress,
  });

  final String serviceTitle;
  final int completedCount;
  final int pendingCount;
  final int totalCount;
  final double progress;

  @override
  Widget build(BuildContext context) {
    final percent = (progress * 100).round();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.primaryBlue, AppTheme.deepBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppTheme.deepBlue.withValues(alpha: 0.16),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Checklist Progress',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withValues(alpha: 0.88),
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '$percent%',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '$completedCount of $totalCount documents ready',
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '$serviceTitle • $pendingCount pending',
            style: TextStyle(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.88),
            ),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.25),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  const _FilterChipItem({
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

class _DocumentChecklistTile extends StatelessWidget {
  const _DocumentChecklistTile({
    required this.documentName,
    required this.isCompleted,
    required this.onToggle,
  });

  final String documentName;
  final bool isCompleted;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.surfaceWhite,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onToggle,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color:
                  isCompleted ? const Color(0xFFBBF7D0) : AppTheme.borderBlue,
            ),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: Checkbox(
                  value: isCompleted,
                  onChanged: (_) => onToggle(),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  documentName,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color:
                        isCompleted ? AppTheme.textMuted : AppTheme.textPrimary,
                    decoration:
                        isCompleted ? TextDecoration.lineThrough : null,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              StatusBadge(
                label: isCompleted ? 'Completed' : 'Pending',
                backgroundColor: isCompleted
                    ? const Color(0xFFDCFCE7)
                    : const Color(0xFFFEF3C7),
                foregroundColor: isCompleted
                    ? const Color(0xFF166534)
                    : const Color(0xFF92400E),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
