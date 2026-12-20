# MYCT Society

Flutter app prototype for society administrators and residents. The current build
uses sample data, so it can be explored before a backend or API is available.

## Run the app

1. Open this folder in VS Code or Android Studio.
2. Start an Android emulator, connect a device, or select Chrome as the target.
3. In the project terminal run:

   ```sh
   flutter pub get
   flutter run
   ```

To run in a browser, use `flutter run -d chrome`. The demo role switcher is at
the top of the home screen. Dashboard figures and updates are sample content.

## Project layout

- `lib/main.dart` starts the application.
- `lib/app/` contains app setup, theme, and shared configuration.
- `lib/features/home/` contains the first home screen feature.
- `web/`, `android/`, `ios/`, and other platform folders are generated Flutter
  platform projects.

Next, build out each dashboard action as its own feature. Later, replace sample
data with a repository/data layer and connect that layer to the API.
