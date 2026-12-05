import 'package:flutter/material.dart';

import 'models/models.dart';

abstract final class PortfolioData {
  static const name = 'Gaurav Attri';
  static const initials = 'GA';
  static const profileImage = 'assets/images/profile.webp';
  static const email = 'gauravattri620@gmail.com';

  static const whatsappNumber = '919815759556';
  static const whatsappGreeting =
      "Hi! I came across your portfolio and I'd love to connect.";
  static String get whatsappChatUrl =>
      'https://wa.me/$whatsappNumber?text=${Uri.encodeComponent(whatsappGreeting)}';

  static const resumeAsset = 'assets/resume/resume.pdf';
  static const resumeFileName = 'Gaurav_Attri_Resume.pdf';

  static const roles = [
    'Senior Flutter Developer',
    'Mobile App Engineer',
    'Cross-Platform Specialist',
  ];

  static const tagline =
      'I build fast, polished apps for Android and iOS with Flutter, '
      'backed by 4+ years of shipping mobile apps from idea to the store.';

  static const about =
      "I'm a Senior Flutter Developer at One5Lab in Mohali, Punjab. "
      'I started out in Android development in 2022, shipping several apps to the Play Store, '
      'before moving to Flutter in 2024. My first Flutter project, ANRML, I built single-handedly '
      'from an empty repo to a live release. Today I build cross-platform apps with a focus on '
      'clean architecture, smooth UI and reliable releases.';

  static const stats = [
    Stat(value: '4+', label: 'Years of experience'),
    Stat(value: '20+', label: 'Apps built'),
    Stat(value: '5+', label: 'Apps live on the stores'),
  ];

  static const skills = [
    'Flutter',
    'Dart',
    'Kotlin',
    'Java',
    'Jetpack Compose',
    'XML Layouts',
    'Bloc',
    'Provider',
    'GetX',
    'Riverpod',
    'Clean Architecture',
    'MVVM',
    'Dependency Injection',
    'Firebase',
    'REST APIs',
    'Dio / Retrofit',
    'Local Storage (Hive, SQLite, Room)',
    'Push Notifications (FCM)',
    'Google Maps & Location',
    'Payment Gateways',
    'Platform Channels',
    'Coroutines & Flow',
    'Animations',
    'Play Store & App Store',
    'Figma',
    'Git',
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
      role: 'Senior Flutter Developer',
      company: 'One5Lab · Mohali, Punjab',
      period: 'Sep 2025 – Present',
      summary:
          'Joined as a Flutter Developer and was promoted to Senior Flutter Developer, '
          'building and shipping cross-platform apps with Flutter.',
    ),
    Experience(
      role: 'Junior Android Developer',
      company: 'Chunky Brains · Mohali, Punjab',
      period: 'Jul 2022 – Sep 2025',
      summary:
          'Built multiple Android apps, several of them live on the Play Store. '
          'Moved into Flutter in 2024 and single-handedly took ANRML from scratch to a live release.',
    ),
    Experience(
      role: 'Android Developer Intern',
      company: 'Chunky Brains · Mohali, Punjab',
      period: 'Apr 2022 – Jun 2022',
      summary: 'Three-month internship where I started my journey in Android app development.',
    ),
  ];

  static const socials = [
    SocialLink(
      label: 'LinkedIn',
      url: 'https://www.linkedin.com/in/gaurav-attri-0456b51b4',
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
