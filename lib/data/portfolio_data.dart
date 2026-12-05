import 'package:flutter/material.dart';

import 'models/models.dart';

abstract final class PortfolioData {
  static const name = 'Your Name';
  static const initials = 'YN';
  static const email = 'you@example.com';

  static const whatsappNumber = '910000000000';
  static const whatsappGreeting =
      "Hi! I came across your portfolio and I'd love to connect.";
  static String get whatsappChatUrl =>
      'https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(whatsappGreeting)}';

  static const resumePath = 'resume.pdf';
  static const resumeFileName = 'Your_Name_Resume.pdf';

  static const roles = [
    'Flutter Developer',
    'Mobile App Engineer',
    'Cross-Platform Specialist',
    'UI/UX Enthusiast',
  ];

  static const tagline =
      'I build fast, beautiful apps for Android, iOS and the web with Flutter & Dart, '
      'from pixel-perfect UI to production-ready architecture.';

  static const about =
      "I'm a Flutter developer who enjoys turning ideas into polished products. "
      'I care about clean architecture, smooth animations and apps that feel native on every platform. '
      'Replace this paragraph with a short story about you: what you build, how you work, '
      "and what kind of role or project you're looking for next.";

  static const stats = [
    Stat(value: '3+', label: 'Years of experience'),
    Stat(value: '15+', label: 'Apps shipped'),
    Stat(value: '100K+', label: 'Users reached'),
  ];

  static const skills = [
    'Flutter',
    'Dart',
    'Firebase',
    'REST & GraphQL',
    'Bloc',
    'Riverpod',
    'Provider',
    'Clean Architecture',
    'Animations',
    'Unit & Widget Testing',
    'CI/CD',
    'Git',
    'Kotlin',
    'Swift',
    'Figma',
  ];

  static const projects = [
    Project(
      title: 'Project One',
      description: 'A short description of the app, the problem it solves and your role in building it.',
      tags: ['Flutter', 'Firebase', 'Bloc'],
      link: 'https://github.com/',
    ),
    Project(
      title: 'Project Two',
      description: 'Highlight a measurable result: downloads, ratings, performance gains or users served.',
      tags: ['Flutter', 'REST', 'Riverpod'],
      link: 'https://play.google.com/',
    ),
    Project(
      title: 'Project Three',
      description: 'Describe an interesting technical challenge you solved along the way.',
      tags: ['Flutter Web', 'Animations'],
    ),
  ];

  static const experience = [
    Experience(
      role: 'Flutter Developer',
      company: 'Company Name',
      period: '2024 – Present',
      summary:
          'What you shipped, the team you worked with and the impact you made.',
    ),
    Experience(
      role: 'Junior Mobile Developer',
      company: 'Previous Company',
      period: '2022 – 2024',
      summary: 'Key responsibilities and achievements in this role.',
    ),
  ];

  static const socials = [
    SocialLink(
      label: 'GitHub',
      url: 'https://github.com/',
      icon: Icons.code_rounded,
    ),
    SocialLink(
      label: 'LinkedIn',
      url: 'https://linkedin.com/',
      icon: Icons.work_outline_rounded,
    ),
    SocialLink(
      label: 'WhatsApp',
      url: 'https://wa.me/$whatsappNumber',
      icon: Icons.chat_outlined,
    ),
    SocialLink(
      label: 'Email',
      url: 'mailto:$email',
      icon: Icons.mail_outline_rounded,
    ),
  ];
}
