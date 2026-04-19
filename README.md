# ibank

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## 🎨 Theme & Styling Guide

This application uses a centralized theme system to keep the design consistent. All colors and styles are defined in `lib/core/theme/`.

### 1. Using Colors
Use the `AppColors` class instead of hardcoding hex colors.
```dart
import '../../../core/theme/app_colors.dart';

// Example Usage:
Container(
  color: AppColors.primary, // Our main brand purple
)
```

### 2. Using Text Styles
Instead of creating new `TextStyle` objects, inherit the standard sizes and weights from the official theme context.
```dart
// Example Usage:
Text(
  'Welcome to iBank',
  style: Theme.of(context).textTheme.titleLarge, 
)
```

### 3. Combining Theme text with Custom Colors
You can override a specific property inside a theme style by using `.copyWith()`.
```dart
Text(
  'Welcome to iBank',
  style: Theme.of(context).textTheme.titleLarge?.copyWith(
    color: AppColors.white, 
  ),
)
```
