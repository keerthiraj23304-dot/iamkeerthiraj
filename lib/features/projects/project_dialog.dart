import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/project.dart';
import '../../shared/widgets/info_chip.dart';
import 'sample_viewer.dart';

Future<void> showProjectDialog(BuildContext context, Project project) {
  return showDialog<void>(
    context: context,
    barrierColor: AppColors.navy.withValues(alpha: 0.55),
    builder: (_) => ProjectDialog(project: project),
  );
}

class ProjectDialog extends StatelessWidget {
  const ProjectDialog({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 780),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Hero(
                      tag: project.title,
                      child: Image.asset(
                        project.heroImage,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: IconButton.filled(
                      tooltip: 'Close',
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.navy,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InfoChip(project.year, icon: Icons.event_rounded),
                    const SizedBox(height: 12),
                    Text(
                      project.title,
                      style: const TextStyle(
                        color: AppColors.navy,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      project.description,
                      style: const TextStyle(
                        color: AppColors.mute,
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (project.samples.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: AppColors.bg,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: const Column(
                          children: [
                            Icon(
                              Icons.auto_stories_outlined,
                              color: AppColors.blue,
                              size: 32,
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Work samples for this project are coming soon.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: AppColors.mute),
                            ),
                          ],
                        ),
                      )
                    else
                      SampleViewer(images: project.samples),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
