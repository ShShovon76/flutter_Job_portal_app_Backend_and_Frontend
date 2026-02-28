// features/job_seeker/presentation/education/education_screen.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:job_portal_app/core/constants/app_colors.dart';
import 'package:job_portal_app/core/constants/app_sizes.dart';
import 'package:job_portal_app/features/job_seeker/provider/profile_provider.dart';
import 'package:job_portal_app/models/job_seeker_profile.dart';
import 'package:job_portal_app/shared/widgets/buttons/primary_button.dart';
import 'package:job_portal_app/shared/widgets/common/loading_overlay.dart';
import 'package:provider/provider.dart';

class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  List<Education> _educations = [];
  bool _isLoading = true;
  bool _isSubmitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadEducations();
  }

  Future<void> _loadEducations() async {
    final provider = Provider.of<JobSeekerProfileProvider>(
      context,
      listen: false,
    );
    final userId = provider.profile?.userId;

    if (userId == null) {
      setState(() {
        _error = 'User not found';
        _isLoading = false;
      });
      return;
    }

    setState(() => _isLoading = true);

    try {
      await provider.loadEducations();
      setState(() {
        _educations = provider.profile?.education ?? [];
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  void _addEducation() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddEditEducationScreen()),
    ).then((added) {
      if (added == true) {
        _loadEducations();
      }
    });
  }

  void _editEducation(Education education) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddEditEducationScreen(education: education),
      ),
    ).then((updated) {
      if (updated == true) {
        _loadEducations();
      }
    });
  }

  Future<void> _deleteEducation(int index) async {
    final confirmed = await _showConfirmDialog(
      'Delete Education',
      'Are you sure you want to delete this education record?',
    );

    if (!confirmed) return;

    final provider = Provider.of<JobSeekerProfileProvider>(
      context,
      listen: false,
    );

    setState(() => _isSubmitting = true);

    try {
      await provider.deleteEducation(_educations[index].id!);

      await _loadEducations(); // reload properly

      _showSnackBar('Education deleted successfully');
    } catch (e) {
      _showSnackBar('Failed to delete education', isError: true);
    } finally {
      setState(() => _isSubmitting = false);
    }
  }

  Future<bool> _showConfirmDialog(String title, String message) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  void _showSnackBar(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  String _formatDateRange(DateTime? start, DateTime? end) {
    final startStr = start != null ? DateFormat('MMM yyyy').format(start) : '';
    final endStr = end != null ? DateFormat('MMM yyyy').format(end) : 'Present';
    return '$startStr - $endStr';
  }

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: _isLoading || _isSubmitting,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Education',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),
          elevation: 0,
          actions: [
            IconButton(icon: const Icon(Icons.add), onPressed: _addEducation),
          ],
        ),
        body: Consumer<JobSeekerProfileProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (provider.error != null) {
              return _buildErrorState();
            }

            final educations = provider.profile?.education ?? [];

            if (educations.isEmpty) {
              return _buildEmptyState();
            }

            return ListView.builder(
              padding: const EdgeInsets.all(AppSizes.md),
              itemCount: educations.length,
              itemBuilder: (context, index) {
                return _buildEducationCard(educations[index], index);
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildEducationList() {
    return RefreshIndicator(
      onRefresh: _loadEducations,
      color: AppColors.primary,
      child: ListView.builder(
        padding: const EdgeInsets.all(AppSizes.md),
        itemCount: _educations.length,
        itemBuilder: (context, index) {
          final education = _educations[index];
          return _buildEducationCard(education, index);
        },
      ),
    );
  }

  Widget _buildEducationCard(Education education, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.md),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.school,
                    color: AppColors.primary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        education.degree,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        education.institution,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton(
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit, size: 18),
                          SizedBox(width: 8),
                          Text('Edit'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, size: 18, color: Colors.red),
                          SizedBox(width: 8),
                          Text('Delete', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ),
                  ],
                  onSelected: (value) {
                    if (value == 'edit') {
                      _editEducation(education);
                    } else if (value == 'delete') {
                      _deleteEducation(index);
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Date Range
            Row(
              children: [
                Icon(
                  Icons.calendar_today,
                  size: 14,
                  color: Colors.grey.shade600,
                ),
                const SizedBox(width: 4),
                Text(
                  _formatDateRange(education.startDate, education.endDate),
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
              ],
            ),

            // Grade
            if (education.grade != null && education.grade!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.grade, size: 14, color: Colors.grey.shade600),
                  const SizedBox(width: 4),
                  Text(
                    'Grade: ${education.grade}',
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.school_outlined,
              size: 80,
              color: AppColors.textDisabled.withOpacity(0.5),
            ),
            const SizedBox(height: 24),
            const Text(
              'No Education Added',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add your educational background to enhance your profile',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              text: 'Add Education',
              onPressed: _addEducation,
              width: 200,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'Something went wrong',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              _error ?? 'Failed to load education',
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              text: 'Try Again',
              onPressed: _loadEducations,
              width: 150,
            ),
          ],
        ),
      ),
    );
  }
}

// Add/Edit Education Screen
class AddEditEducationScreen extends StatefulWidget {
  final Education? education;

  const AddEditEducationScreen({super.key, this.education});

  @override
  State<AddEditEducationScreen> createState() => _AddEditEducationScreenState();
}

class _AddEditEducationScreenState extends State<AddEditEducationScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _degreeController;
  late TextEditingController _institutionController;
  late TextEditingController _gradeController;
  DateTime? _startDate;
  DateTime? _endDate;
  bool _isCurrentlyStudying = false;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _degreeController = TextEditingController(
      text: widget.education?.degree ?? '',
    );
    _institutionController = TextEditingController(
      text: widget.education?.institution ?? '',
    );
    _gradeController = TextEditingController(
      text: widget.education?.grade ?? '',
    );
    _startDate = widget.education?.startDate;
    _endDate = widget.education?.endDate;
    _isCurrentlyStudying = widget.education?.endDate == null;
  }

  @override
  void dispose() {
    _degreeController.dispose();
    _institutionController.dispose();
    _gradeController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context, bool isStart) async {
    final initialDate = isStart
        ? (_startDate ?? DateTime.now().subtract(const Duration(days: 365 * 3)))
        : (_endDate ?? DateTime.now());

    final firstDate = isStart ? DateTime(1900) : (_startDate ?? DateTime(1900));
    final lastDate = isStart ? DateTime.now() : DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(primary: AppColors.primary),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
        } else {
          _endDate = picked;
        }
      });
    }
  }

  Future<void> _saveEducation() async {
    if (!_formKey.currentState!.validate()) return;
    if (_startDate == null) {
      _showSnackBar('Please select start date', isError: true);
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final provider = Provider.of<JobSeekerProfileProvider>(
        context,
        listen: false,
      );
      final userId = provider.profile?.userId;

      if (userId == null) {
        _showSnackBar('User not found', isError: true);
        return;
      }

      final education = Education(
        id: widget.education?.id ?? 0,
        degree: _degreeController.text.trim(),
        institution: _institutionController.text.trim(),
        startDate: _startDate!,
        endDate: _isCurrentlyStudying ? null : _endDate,
        grade: _gradeController.text.isNotEmpty ? _gradeController.text : null,
      );

      if (widget.education == null) {
        await provider.addEducation(education);
      } else {
        await provider.updateEducation(widget.education!.id!, education);
      }

      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      setState(() => _isSubmitting = false);
      _showSnackBar('Failed to save education', isError: true);
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: _isSubmitting,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.education == null ? 'Add Education' : 'Edit Education',
          ),
          elevation: 0,
          actions: [
            TextButton(
              onPressed: _saveEducation,
              style: TextButton.styleFrom(
                // Change this from Colors.white to your primary color or black
                foregroundColor: AppColors.primary,
                textStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              child: const Text('Save'),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSizes.md),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Degree
                TextFormField(
                  controller: _degreeController,
                  decoration: const InputDecoration(
                    labelText: 'Degree *',
                    hintText: 'e.g. Bachelor of Science in Computer Science',
                    prefixIcon: Icon(Icons.school),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Degree is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Institution
                TextFormField(
                  controller: _institutionController,
                  decoration: const InputDecoration(
                    labelText: 'Institution *',
                    hintText: 'e.g. University of Technology',
                    prefixIcon: Icon(Icons.location_city),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Institution is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Start Date
                ListTile(
                  title: const Text('Start Date *'),
                  subtitle: Text(
                    _startDate == null
                        ? 'Select start date'
                        : DateFormat('MMM yyyy').format(_startDate!),
                  ),
                  leading: const Icon(Icons.calendar_today),
                  onTap: () => _selectDate(context, true),
                  tileColor: Colors.grey.shade50,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const SizedBox(height: 8),

                // Currently Studying Checkbox
                CheckboxListTile(
                  title: const Text('I am currently studying here'),
                  value: _isCurrentlyStudying,
                  onChanged: (value) {
                    setState(() {
                      _isCurrentlyStudying = value ?? false;
                      if (_isCurrentlyStudying) {
                        _endDate = null;
                      }
                    });
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: AppColors.primary,
                ),

                // End Date
                if (!_isCurrentlyStudying)
                  ListTile(
                    title: const Text('End Date *'),
                    subtitle: Text(
                      _endDate == null
                          ? 'Select end date'
                          : DateFormat('MMM yyyy').format(_endDate!),
                    ),
                    leading: const Icon(Icons.calendar_today),
                    onTap: () => _selectDate(context, false),
                    tileColor: Colors.grey.shade50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                const SizedBox(height: 16),

                // Grade (Optional)
                TextFormField(
                  controller: _gradeController,
                  decoration: const InputDecoration(
                    labelText: 'Grade (Optional)',
                    hintText: 'e.g. 3.8 GPA, First Class, etc.',
                    prefixIcon: Icon(Icons.grade),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
