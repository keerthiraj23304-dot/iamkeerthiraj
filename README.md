# iamkeerthiraj

[![CI](https://github.com/keerthiraj23304-dot/iamkeerthiraj/actions/workflows/ci.yml/badge.svg)](https://github.com/keerthiraj23304-dot/iamkeerthiraj/actions/workflows/ci.yml)
[![Deploy](https://github.com/keerthiraj23304-dot/iamkeerthiraj/actions/workflows/deploy.yml/badge.svg)](https://github.com/keerthiraj23304-dot/iamkeerthiraj/actions/workflows/deploy.yml)
![Flutter](https://img.shields.io/badge/Flutter-3.44-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.12-0175C2?logo=dart)

Personal portfolio of **Keerthiraj KA (ಕೀರ್ತಿರಾಜ್ ಕೆ.ಎ.)**, Content Developer & Visual Designer.
I turn state board textbooks into clear, student-friendly pages in Kannada and English.

**Live site:** https://keerthiraj23304-dot.github.io/iamkeerthiraj/

---

## Features

- **Responsive layout:** a two-column hero on desktop that stacks on mobile, and grids that change from 3 to 2 to 1 columns.
- **Sticky navigation:** smooth scrolling to each section with the current section highlighted. Phones get a hamburger menu that opens a drawer.
- **Animated:** a branded splash loader, sections that reveal on scroll, hover effects on cards, and a Hero transition into project details.
- **Project gallery:** each project opens a detail dialog with a work-sample slider (arrows plus dot indicators).
- **Journey timeline:** experience and education shown on a connected vertical timeline.
- **One-tap contact:** WhatsApp, email and phone.
- **Bilingual typography:** Poppins and Inter (Google Fonts) with a Noto Sans Kannada fallback.
- **SEO and sharing:** page title, description, Open Graph tags and a PWA manifest.

## Tech stack

| Area | Tools |
| --- | --- |
| Framework | Flutter 3.44 (web, Android, iOS, desktop) |
| Language | Dart 3.12 |
| Packages | `google_fonts`, `url_launcher` |
| Quality | `flutter_lints`, widget and unit tests |
| CI/CD | GitHub Actions, GitHub Pages |

## Project structure

```
lib/
├── main.dart                    # Entry point
├── app.dart                     # MaterialApp, theme, splash → home
├── core/
│   ├── theme/
│   │   ├── app_colors.dart      # Brand palette & gradient
│   │   └── app_theme.dart       # ThemeData, fonts, card decoration
│   └── utils/
│       ├── launcher.dart        # WhatsApp / email / phone helpers
│       └── responsive.dart      # Breakpoints & grid helpers
├── data/
│   ├── models/                  # Project, Experience, Skill, Stat
│   └── portfolio_data.dart      # ✏️  ALL site content lives here
├── features/
│   ├── splash/                  # Loading screen
│   ├── home/
│   │   ├── home_page.dart       # Scaffold, nav, scroll handling
│   │   └── sections/            # hero, about, journey, projects, skills, contact, footer
│   └── projects/                # Project card, detail dialog, sample viewer
└── shared/widgets/              # NavBar, SectionHeader, InfoChip, TimelineStep, RevealOnScroll
test/
├── app_test.dart                # Widget tests (boot, projects, dialog, mobile menu)
└── core/responsive_test.dart    # Unit tests
```

## Getting started

Prerequisite: the [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.44 or newer).

```bash
git clone https://github.com/keerthiraj23304-dot/iamkeerthiraj.git
cd iamkeerthiraj
flutter pub get
flutter run -d chrome          # run locally in the browser
```

Other useful commands:

```bash
flutter analyze                # static analysis
flutter test                   # run all tests
dart format lib test           # format code
flutter build web --release    # production build → build/web
```

## Editing content

All text, links and projects are in **`lib/data/portfolio_data.dart`**, so you don't need to touch any UI code.

**To add a project**, put the cover image in `assets/images/` and add an entry:

```dart
Project(
  title: 'My New Project',
  year: '2026',
  description: 'Short description of the work.',
  cover: 'assets/images/my_cover.jpg',
  banner: 'assets/images/my_banner.jpg',        // optional, used in the dialog
  samples: [                                     // optional, shows the slider
    'assets/images/my_sample_1.jpg',
    'assets/images/my_sample_2.jpg',
  ],
),
```

Everything in `assets/images/` is bundled automatically.

## App logo & icons

The **KA monogram** logo is vector artwork in `assets/branding/`:

| File | Used for |
| --- | --- |
| `logo.svg` / `.png` | Rounded icon: web favicon, Android (legacy), Windows, macOS |
| `logo_full.svg` / `.png` | Full-bleed square: iOS and maskable web icons |
| `logo_foreground` + `logo_background` | Android adaptive icon layers |

To regenerate the icons for every platform after you change the PNGs:

```bash
dart run flutter_launcher_icons
```

The settings are in the `flutter_launcher_icons:` section of `pubspec.yaml`.

## CI/CD

| Workflow | Trigger | What it does |
| --- | --- | --- |
| [`ci.yml`](.github/workflows/ci.yml) | Push or PR to `main` | Format check, `flutter analyze`, `flutter test --coverage`, `flutter build web` |
| [`deploy.yml`](.github/workflows/deploy.yml) | Push to `main` or manual run | Runs the tests, builds web with the right `--base-href`, and deploys to GitHub Pages |
| [`dependabot.yml`](.github/dependabot.yml) | Weekly | Opens PRs to update pub packages and GitHub Actions |

### One-time GitHub Pages setup

1. Open the repo on GitHub and go to **Settings → Pages**.
2. Under **Build and deployment → Source**, choose **GitHub Actions**.
3. Go to **Actions → Deploy to GitHub Pages → Run workflow**, or push to `main`.

The site is then live at `https://keerthiraj23304-dot.github.io/iamkeerthiraj/`.

## Contact

- WhatsApp / Phone: +91 80955 82785
- Email: keerthiraj23303@gmail.com
- Location: Mysore, Karnataka

---

© Keerthiraj KA. Built with Flutter.
