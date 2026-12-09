/// A portfolio project. Add work samples later with
/// `samples: ['assets/images/ktbs6_1.jpg', ...]`.
class Project {
  const Project({
    required this.title,
    required this.year,
    required this.description,
    required this.cover,
    this.banner,
    this.samples = const [],
  });

  final String title;
  final String year;
  final String description;
  final String cover;
  final String? banner;
  final List<String> samples;

  String get heroImage => banner ?? cover;
}
