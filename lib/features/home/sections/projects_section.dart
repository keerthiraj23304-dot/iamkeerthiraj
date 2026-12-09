import 'package:flutter/material.dart';

import '../../../core/utils/responsive.dart';
import '../../../data/portfolio_data.dart';
import '../../projects/project_card.dart';
import '../../projects/project_dialog.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        const gap = 22.0;
        final cols = Responsive.columns(c.maxWidth);
        final w = Responsive.itemWidth(c.maxWidth, cols, gap);
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final p in PortfolioData.projects)
              SizedBox(
                width: w,
                child: ProjectCard(
                  project: p,
                  onTap: () => showProjectDialog(context, p),
                ),
              ),
          ],
        );
      },
    );
  }
}
