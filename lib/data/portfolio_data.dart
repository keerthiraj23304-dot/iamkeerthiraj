import 'package:flutter/material.dart';

import 'models/experience.dart';
import 'models/project.dart';
import 'models/skill.dart';

/// All portfolio content lives here. Edit this file to update the site.
abstract final class PortfolioData {
  // ---------- Profile ----------
  static const name = 'Keerthiraj KA';
  static const nameKannada = 'ಕೀರ್ತಿರಾಜ್ ಕೆ.ಎ.';
  static const initials = 'KA';
  static const role = 'Content Developer & Visual Designer';
  static const tagline =
      'I turn state board textbooks into clear, student-friendly pages in Kannada and English.';
  static const location = 'Mysore, Karnataka';

  // ---------- Contact ----------
  static const whatsApp = '918095582785';
  static const phone = '+918095582785';
  static const phoneDisplay = '8095582785';
  static const email = 'keerthiraj23303@gmail.com';

  // ---------- About ----------
  static const about = [
    'I’m a digital education content developer with 2 years of experience at Vidwath Innovative Solutions. I design curriculum content for Kannada and English medium students, keeping every page true to the syllabus and easy to read.',
    'I hold an M.Sc. in Geography from the University of Mysore and a B.Lib.I.Sc (2026).',
  ];

  static const languages = [
    'ಕನ್ನಡ – Native',
    'English – Professional',
    location,
  ];

  static const stats = [
    Stat('2+', 'Years experience'),
    Stat('7', 'Projects'),
    Stat('2', 'Languages'),
  ];

  // ---------- Journey ----------
  static const journey = [
    Experience(
      period: '2024 – Present',
      title: 'Content Developer / Visual Designer',
      description:
          'Vidwath Innovative Solutions. Developed and formatted state board content, kept bilingual materials visually consistent, and delivered digital and print work with academic and production teams.',
    ),
    Experience(
      period: '2024 · 3 months',
      title: 'Intern',
      description:
          'Vidwath Innovative Solutions. Learned the production workflow and helped deliver educational assets.',
    ),
    Experience(
      period: '2024 → 2026',
      title: 'M.Sc. Geography, then B.Lib.I.Sc',
      description:
          'University of Mysore (78%), followed by Library and Information Science in 2026.',
    ),
  ];

  // ---------- Projects ----------
  static const projects = [
    Project(
      title: 'KTBS 6th Std New Syllabus Updation',
      year: '2025',
      description:
          'Karnataka state board 6th standard content updated to the new syllabus.',
      cover: 'assets/images/s6a.jpg',
      banner: 'assets/images/s6b.jpg',
    ),
    Project(
      title: 'Nalikali Project',
      year: '2025',
      description: 'A learning project for Class 1 to 3.',
      cover: 'assets/images/nali.jpg',
    ),
    Project(
      title: 'Smart Books for Labour Department',
      year: '2025',
      description:
          'QR code scan books for Class 8 to 10, linking to video lessons, audio support, additional notes and practice questions.',
      cover: 'assets/images/smart.jpg',
    ),
    Project(
      title: 'Chinnara Pettige Project',
      year: '2025',
      description: 'A set of activity books for young learners.',
      cover: 'assets/images/chin.jpg',
    ),
    Project(
      title: 'KTBS 7th & 8th Std New Syllabus Updation',
      year: '2026',
      description:
          'Class 7 and 8 content updated for the revised syllabus, with updated content and chapter changes.',
      cover: 'assets/images/k78.jpg',
    ),
    Project(
      title: 'Bilingual Project',
      year: '2026',
      description:
          'Kannada and English language content for Class 1 to 5, covering English, Maths and EVS.',
      cover: 'assets/images/bil.jpg',
    ),
    Project(
      title: 'AI Project',
      year: 'Ongoing',
      description:
          'AI project ideas for Class 5 to 10: agriculture, healthcare, education, environment and smart city, with step-by-step guidance.',
      cover: 'assets/images/ai.jpg',
    ),
  ];

  // ---------- Skills ----------
  static const skills = [
    Skill(
      title: 'Design & documentation',
      description:
          'MS Word advanced formatting and MS PowerPoint presentation design.',
      icon: Icons.description_outlined,
    ),
    Skill(
      title: 'Visual communication',
      description: 'Layout, typography, infographics and educational mapping.',
      icon: Icons.palette_outlined,
    ),
    Skill(
      title: 'Bilingual content',
      description:
          'ಕನ್ನಡ and English content development, built for state board standards.',
      icon: Icons.translate_rounded,
    ),
    Skill(
      title: 'Working with teams',
      description:
          'Time management and collaborative production under tight deadlines.',
      icon: Icons.groups_outlined,
    ),
  ];
}
