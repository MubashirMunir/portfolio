# Flutter Provider Portfolio

Premium responsive Flutter Web portfolio for a Flutter Developer and SaaS Builder.

This version uses **Provider** for page state, navigation state, and section scrolling. It follows a cleaner architecture with reusable widgets and public class names instead of underscore-starting private widget classes.

## Features

- Flutter Web portfolio
- Provider state management
- Responsive design for mobile, tablet, laptop, and desktop
- Vibrant neon premium glassmorphism UI
- Animated aurora/particle hero background
- Animated glowing borders and pulsing availability badge
- Smooth section navigation
- Reusable widgets to avoid repeated code
- Services, projects, tech stack, process, testimonials, and contact sections
- Easy data customization from one file

## Run

```bash
flutter pub get
flutter run -d chrome
```

## Build for production

```bash
flutter build web --release
```

The production site will be inside:

```text
build/web
```

## Customize

All user-facing strings are centralized here:

```text
lib/core/app_strings.dart
```

Update your name, email, links, section text, projects, skills, services, testimonials, and button labels from this one file. `app_data.dart` only maps those strings into typed models.

## Structure

```text
lib/
  app/        App entry and theme
  core/       Colors, breakpoints, data, helpers
  models/     Strongly typed portfolio models
  state/      Provider controller
  pages/      Main page
  sections/   Page sections
  widgets/    Reusable UI widgets
```
