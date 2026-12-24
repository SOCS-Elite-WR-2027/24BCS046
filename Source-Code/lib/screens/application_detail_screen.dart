import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../models/adoption_application_model.dart';
import '../providers/adoption_provider.dart';
import '../widgets/app_button.dart';
import '../widgets/application_status_badge.dart';
import '../widgets/responsive_container.dart';

/// Displays full adoption application details and local status update controls.
class ApplicationDetailScreen extends StatelessWidget {
  const ApplicationDetailScreen({super.key, required this.application});

  final AdoptionApplicationModel application;

  String _formatDate(String iso) {
    if (iso.length >= 10) return iso.substring(0, 10);
    return iso.isEmpty ? 'Unknown' : iso;
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AdoptionProvider>();
    final current = provider.applications
            .cast<AdoptionApplicationModel?>()
            .firstWhere((a) => a?.id == application.id, orElse: () => null) ??
        application;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('${current.petName} Application')),
      body: SingleChildScrollView(
        child: ResponsiveContainer(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                current.petName,
                                style: textTheme.headlineMedium,
                              ),
                            ),
                            ApplicationStatusBadge(status: current.status),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Application ID: ${current.id}',
                          style: textTheme.bodyMedium,
                        ),
                        Text(
                          'Submitted Date: ${_formatDate(current.createdAtIso)}',
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Applicant & Home Details',
                            style: textTheme.titleLarge),
                        const SizedBox(height: AppSpacing.sm),
                        _DetailRow(label: 'Name', value: current.applicantName),
                        if (current.applicantAge > 0)
                          _DetailRow(
                            label: 'Age',
                            value: '${current.applicantAge}',
                          ),
                        _DetailRow(
                            label: 'Email', value: current.applicantEmail),
                        if (current.applicantPhone.isNotEmpty)
                          _DetailRow(
                            label: 'Phone',
                            value: current.applicantPhone,
                          ),
                        if (current.applicantAddress.isNotEmpty)
                          _DetailRow(
                            label: 'Address',
                            value: current.applicantAddress,
                          ),
                        if (current.petCareExperience.isNotEmpty)
                          _DetailRow(
                            label: 'Experience',
                            value: current.petCareExperience,
                          ),
                        if (current.familyDetails.isNotEmpty)
                          _DetailRow(
                            label: 'Family',
                            value: current.familyDetails,
                          ),
                        if (current.homeType.isNotEmpty)
                          _DetailRow(
                            label: 'Home Type',
                            value: current.homeType,
                          ),
                        if (current.notes.isNotEmpty)
                          _DetailRow(label: 'Notes', value: current.notes),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Card(
                  color: AppColors.surfaceVariant,
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Demo Status Review',
                          style: textTheme.titleMedium,
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          'Simulate shelter review to trigger a status change notification.',
                          style: textTheme.bodyMedium,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Wrap(
                          spacing: AppSpacing.sm,
                          runSpacing: AppSpacing.sm,
                          children: [
                            AppButton(
                              label: 'Approve',
                              icon: Icons.check_circle_outline,
                              onPressed: () => provider.updateStatus(
                                current.id,
                                ApplicationStatus.approved,
                              ),
                            ),
                            AppButton(
                              label: 'Reject',
                              icon: Icons.cancel_outlined,
                              variant: AppButtonVariant.secondary,
                              onPressed: () => provider.updateStatus(
                                current.id,
                                ApplicationStatus.rejected,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xxs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ),
          Expanded(
            child: Text(value, style: Theme.of(context).textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}
