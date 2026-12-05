# profile-portfolio

My personal portfolio: a single-page Flutter web app with scroll animations, a downloadable resume and a Flutter Blue theme.

Live at **https://gaurav-attri.web.app**

## Features

- One page with Hero, About, Skills, Projects, Experience and Contact sections
- Fade-and-slide reveal as sections scroll into view, a typing role line, count-up stats and a floating avatar
- Sticky frosted navbar that highlights the current section and scrolls smoothly when clicked
- Scroll progress bar and back-to-top button
- Resume download from the hero, navbar and mobile menu
- Responsive layout with a side menu below 800px

## Tech stack

- Flutter (web)
- [flutter_bloc](https://pub.dev/packages/flutter_bloc) Cubits with [equatable](https://pub.dev/packages/equatable) states
- Outfit font bundled in `assets/fonts`
- [url_launcher](https://pub.dev/packages/url_launcher), [web](https://pub.dev/packages/web), [share_plus](https://pub.dev/packages/share_plus) and [path_provider](https://pub.dev/packages/path_provider) for resume download on mobile and Windows
- Firebase Hosting

## Getting started

```bash
flutter pub get
flutter run -d chrome
```

Run the tests and build for release:

```bash
flutter test
flutter build web
```

The release build is written to `build/web`.

## Deploying

Hosted on Firebase (project `gaurav-attri`). After building:

```bash
firebase deploy --only hosting
```

## Making it yours

| What | Where |
|---|---|
| Name, roles, bio, stats, skills, projects, experience, social links | `lib/data/portfolio_data.dart` |
| Resume PDF | `assets/resume/resume.pdf` |
| Theme colours | `lib/core/theme/app_colors.dart` |
| Fonts and text styles | `lib/core/theme/app_theme.dart` |
| Page title, meta tags, link preview and loading splash | `web/index.html`, `web/og-image.jpg` |

## Project structure

```
lib/
├── main.dart, app.dart
├── core/            theme, breakpoints, link and file-download helpers
├── data/            models and portfolio content
└── presentation/
    ├── navigation/  NavigationCubit, ScrollService, section enum
    ├── typewriter/  TypewriterCubit
    ├── home/        HomePage and its sections
    └── widgets/     reusable UI and animation widgets
```

State is kept in Cubits: `NavigationCubit` tracks the active section, scroll progress and back-to-top visibility, and `TypewriterCubit` drives the rotating role text. Hover effects and looping animations are local to their widgets.

## Credits

The LinkedIn and WhatsApp icons in `assets/fonts/BrandIcons.otf` are a subset of [Font Awesome Free](https://fontawesome.com) (icons CC BY 4.0, font SIL OFL 1.1).
