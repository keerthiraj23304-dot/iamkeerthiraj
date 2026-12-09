import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Slide viewer for a project's work samples.
class SampleViewer extends StatefulWidget {
  const SampleViewer({super.key, required this.images});

  final List<String> images;

  @override
  State<SampleViewer> createState() => _SampleViewerState();
}

class _SampleViewerState extends State<SampleViewer> {
  final _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int n) {
    final count = widget.images.length;
    _controller.animateToPage(
      (n + count) % count,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: Stack(
            alignment: Alignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: PageView(
                  controller: _controller,
                  onPageChanged: (v) => setState(() => _index = v),
                  children: [
                    for (final s in widget.images)
                      Image.asset(s, fit: BoxFit.contain),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton.filledTonal(
                  tooltip: 'Previous',
                  onPressed: () => _goTo(_index - 1),
                  icon: const Icon(Icons.chevron_left),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: IconButton.filledTonal(
                  tooltip: 'Next',
                  onPressed: () => _goTo(_index + 1),
                  icon: const Icon(Icons.chevron_right),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < widget.images.length; i++)
              GestureDetector(
                onTap: () => _goTo(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: i == _index ? 22 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: i == _index ? AppColors.blue : AppColors.border,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          'Slide ${_index + 1} of ${widget.images.length}',
          style: const TextStyle(
            color: AppColors.blue,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
