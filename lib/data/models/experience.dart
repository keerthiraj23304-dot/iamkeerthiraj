/// One entry on the journey timeline.
class Experience {
  const Experience({
    required this.period,
    required this.title,
    required this.description,
  });

  final String period;
  final String title;
  final String description;
}
