import 'package:material_ui/material_ui.dart';
import '../constants/app_colors.dart';
import '../models/adoption_application_model.dart';
import '../providers/adoption_provider.dart';
import 'status_badge.dart';

/// Displays an adoption application's status (Pending, Approved, Rejected).
class ApplicationStatusBadge extends StatelessWidget {
  const ApplicationStatusBadge({super.key, required this.status});

  final ApplicationStatus status;

  @override
  Widget build(BuildContext context) {
    final label = AdoptionProvider.statusLabel(status);
    final (bg, fg, icon) = switch (status) {
      ApplicationStatus.approved => (
          AppColors.successLight,
          AppColors.success,
          Icons.check_circle_outline,
        ),
      ApplicationStatus.rejected => (
          AppColors.errorLight,
          AppColors.error,
          Icons.cancel_outlined,
        ),
      ApplicationStatus.submitted || ApplicationStatus.underReview => (
          AppColors.warningLight,
          AppColors.warning,
          Icons.hourglass_bottom_rounded,
        ),
    };

    return StatusBadge(
      label: label,
      backgroundColor: bg,
      foregroundColor: fg,
      icon: icon,
    );
  }
}
