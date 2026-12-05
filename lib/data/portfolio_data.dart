import 'package:flutter/material.dart';

import 'models/models.dart';

abstract final class PortfolioData {
  static const name = 'Gaurav Attri';
  static const initials = 'GA';
  static const profileImage = 'assets/images/profile.webp';
  static const email = 'gauravattri351@gmail.com';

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
      title: 'Genii: Save Spots & Plan Trips',
      year: 2025,
      platform: 'Android & iOS',
      description:
          'An AI travel planner that turns the spots you save from Instagram and TikTok reels '
          'into real trips. Paste a reel or describe your destination, days and vibe, and Genii '
          'builds a wish list, a visual map and a full itinerary, with an in-app AI chat '
          'assistant that helps pick everything for the perfect trip.',
      role:
          'Sole Flutter developer: built the entire Android and iOS app single-handedly, '
          'including the AI chat assistant, trip-planning flows and in-app purchases.',
      tags: ['Flutter', 'MobX', 'Dio', 'In-App Purchases'],
      icon: 'assets/images/projects/genii.webp',
      links: [
        StoreLink(
          Store.googlePlay,
          url: 'https://play.google.com/store/apps/details?id=com.genii.app',
        ),
        StoreLink(
          Store.appStore,
          url: 'https://apps.apple.com/in/app/genii-save-spots-plan-trips/id6760295865',
        ),
      ],
    ),
    Project(
      title: 'Slidz – AI Presentation',
      year: 2026,
      platform: 'Android & iOS',
      description:
          'An AI presentation maker for mobile. Type a prompt and get a complete AI-generated '
          "deck, then edit any slide's content, reorder slides, and attach audio or video to "
          'individual slides.',
      role:
          'Sole Flutter developer: built the entire Android and iOS front end single-handedly, '
          'including live HTML slide previews in a WebView, real-time generation progress over '
          'streams, push notifications, and payments with in-app purchases and Stripe.',
      tags: [
        'Flutter',
        'GetX',
        'WebView',
        'Firebase',
        'Dio',
        'Streams',
        'IAP & Stripe',
      ],
      icon: 'assets/images/projects/slidz.webp',
      links: [
        StoreLink(
          Store.googlePlay,
          url: 'https://play.google.com/store/apps/details?id=com.slidz.mobile',
        ),
        StoreLink.comingSoon(Store.appStore),
      ],
    ),
    Project(
      title: 'YouSpeak: Language Practice',
      year: 2025,
      platform: 'Android & iOS',
      description:
          'A shadowing app for language learners. Pick audio from local files, cloud storage or '
          'any YouTube video, loop the exact section you want, then record yourself and compare '
          'your pronunciation with the original.',
      role:
          'Flutter Developer: built the Android and iOS app, including the YouTube player, '
          'section looping and in-app purchases.',
      tags: ['Flutter', 'GetX', 'YouTube Player', 'In-App Purchases'],
      icon: 'assets/images/projects/youspeak.webp',
      links: [
        StoreLink(
          Store.googlePlay,
          url: 'https://play.google.com/store/apps/details?id=com.voice.mimic',
        ),
        StoreLink(
          Store.appStore,
          url: 'https://apps.apple.com/in/app/youspeak-language-practice/id6748743239',
        ),
      ],
    ),
    Project(
      title: 'ANRML CMMS',
      year: 2025,
      platform: 'Android',
      description:
          'A maintenance management (CMMS) app for the mining industry. Log equipment '
          'breakdowns, assign technician teams, manage equipment and track maintenance history, '
          'with offline data logging for underground sites with no connectivity.',
      role:
          'Sole Flutter developer: built the app single-handedly from an empty repo to a live '
          'release, including offline logging and sync, push notifications and Firebase '
          'integration.',
      tags: [
        'Flutter',
        'Provider',
        'Firebase',
        'HTTP',
        'Push Notifications',
        'Offline Sync',
      ],
      icon: 'assets/images/projects/anrml.webp',
      links: [
        StoreLink(
          Store.googlePlay,
          url: 'https://play.google.com/store/apps/details?id=com.anrml',
        ),
        StoreLink.comingSoon(Store.appStore),
      ],
    ),
    Project(
      title: 'Najaf Homes & Baghdad Homes',
      year: 2023,
      platform: 'Android',
      description:
          'Real-estate marketplace apps for Najaf and Baghdad, Iraq. Owners post properties for '
          'sale or rent, buyers browse listings and chat with owners in-app, and real-estate '
          'agencies can register their business. Baghdad Homes is the same platform adapted '
          'for Baghdad.',
      role:
          'Junior Android Developer in a team: built app screens and UI in Kotlin and XML, '
          'then handled post-launch updates and production issues for both apps.',
      tags: [
        'Kotlin',
        'XML Layouts',
        'Retrofit',
        'Firebase',
        'Push Notifications',
        'In-App Chat',
      ],
      icon: 'assets/images/projects/najaf.webp',
      links: [
        StoreLink(
          Store.googlePlay,
          url: 'https://play.google.com/store/apps/details?id=com.najafhomes',
          label: 'Najaf',
        ),
        StoreLink(
          Store.googlePlay,
          url: 'https://play.google.com/store/apps/details?id=com.baghdadhomes',
          label: 'Baghdad',
        ),
      ],
    ),
    Project(
      title: 'MenuBazaar – Digital QR Menu',
      year: 2023,
      platform: 'Android',
      description:
          'A digital QR menu platform for restaurants. Owners register their store, update the '
          'menu day to day and run offers. Diners scan a table QR code to view the menu and '
          'order, and can log in with their phone number to see their order history. Businesses '
          'can also register kitchens to manage multiple outlets and track order status in real '
          'time.',
      role:
          'Sole Android developer: built the native Android app single-handedly, including menu '
          'management, phone-number login, multi-outlet kitchen management and real-time order '
          'tracking.',
      tags: [
        'Kotlin',
        'Jetpack Compose',
        'XML Layouts',
        'Retrofit',
        'Firebase Auth',
        'Push Notifications',
      ],
      icon: 'assets/images/projects/menubazaar.webp',
      links: [
        StoreLink(
          Store.googlePlay,
          url: 'https://play.google.com/store/apps/details?id=chunkybrains.menubazaar',
        ),
      ],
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
