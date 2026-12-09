import 'package:flutter/material.dart';

import '../../../data/portfolio_data.dart';
import '../../../shared/widgets/timeline_step.dart';

class JourneySection extends StatelessWidget {
  const JourneySection({super.key});

  @override
  Widget build(BuildContext context) {
    const items = PortfolioData.journey;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++)
            TimelineStep(item: items[i], isLast: i == items.length - 1),
        ],
      ),
    );
  }
}
