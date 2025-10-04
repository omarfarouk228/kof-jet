# Flutter Image Gallery App

## Overview

A simple and elegant Flutter application to browse a collection of images from Unsplash. The app features a grid layout, hero animations, a fullscreen image viewer with swipe navigation, and a favorites system. It also includes a modern, responsive UI with a shimmer loading effect for a polished user experience.

## Features

*   **Responsive Image Grid:** The grid automatically adjusts the number of columns based on the screen width, providing an optimal viewing experience on both mobile and web.
*   **Hover Animation (Web):** On the web, images scale up and a subtle shadow effect is applied when hovered over, providing a more interactive feel.
*   **Shimmer Loading Effect:** A smooth loading animation is shown while images are being fetched from the network.
*   **Hero Animations:** Smooth transition from the grid view to the fullscreen view.
*   **Fullscreen Viewer:** Allows users to view images in fullscreen and swipe between them.
*   **Favorites:** Users can mark and unmark images as favorites.
*   **Modern Theme:** A Material 3 theme with a violet and rose color scheme.

## Project Structure

```
.
├── lib
│   ├── main.dart
│   ├── models
│   │   └── image_item.dart
│   ├── screens
│   │   ├── fullscreen_image_screen.dart
│   │   └── home_screen.dart
│   └── widgets
│       └── image_card.dart
├── pubspec.yaml
└── blueprint.md
```

## Current Plan & Recent Changes

### Implemented
1.  **Project Setup:**
    *   Added `provider` and `shimmer` dependencies.
    *   Created the necessary folders: `models`, `screens`, `widgets`.
2.  **Data Model:**
    *   Created the `ImageItem` class to represent image data.
3.  **UI - Home Screen:**
    *   Implemented the `HomeScreen` with a `GridView`.
4.  **UI - Fullscreen Viewer:**
    *   Implemented the `FullScreenImageScreen` with a `PageView`.
5.  **State Management:**
    *   Created a `FavoritesProvider` to manage favorite images.
6.  **Theming:**
    *   Defined a custom Material 3 theme in `main.dart`.
7.  **Enhancements & Bug Fixes:**
    *   **Responsive Grid:** Updated the `HomeScreen` to use `SliverGridDelegateWithMaxCrossAxisExtent`, making the image grid responsive to different screen sizes.
    *   **Hover Animation:** Added a scale and elevation animation to the `ImageCard` on web when a user hovers over an image.
    *   **Added Shimmer Effect:** Implemented a shimmer loading animation for images in both the grid view (`ImageCard`) and the fullscreen view (`FullScreenImageScreen`).
    *   **Fixed Fullscreen Crash:** Resolved a `_TypeError (Null check operator used on a null value)` in the `FullScreenImageScreen`.
    *   **Updated Image Links:** Replaced broken image URLs with new ones.
