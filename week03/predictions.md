Task 1 — Register the asset

| Step | Prediction: what will you see? | What you saw | Same? |
| a. Add `Image.asset('assets/images/logo.png')` to the stub ProfileScreen, press R (hot restart), switch to Profile | The app will run, but the logo will not load. An asset-loading error will appear in the console. | The app launched, but the logo could not load. The console showed an asset-loading error for `assets/images/logo.png`. | Yes |
| b. Declare the folder in pubspec.yaml, then press R | The logo will appear on the Profile screen without an asset-loading error. | After registering `assets/images/` under `flutter:` in `pubspec.yaml` and running `flutter pub get`, the logo appeared successfully on the Profile screen. | Yes |
The app built because Flutter could compile the Dart code without checking whether the image was registered. However, when the Profile screen tried to display the image at runtime, Flutter could not find it in the asset bundle. Registering the asset folder in pubspec.yaml allowed Flutter to include and load the image.

Task 2 — EventCard
Self-check 2 prediction
If I remove the `Expanded` widget around the details and use a very long title, I predict that the details will not receive a bounded width. This may cause a layout overflow.

Task 3 — EventsScreen: list, then grid

| Step | Prediction | What you saw | Same? |
| a. Drag the Chrome window from narrower than 600 px to wider | Below 600 px, I predict the events will appear in a vertical list. When the window reaches 600 px or wider, I predict they will change into a grid with multiple columns. | Below 600 px, the events appeared in a vertical list. At 600 px or wider, they appeared in a three-column grid. | Yes |
| b. Change `mainAxisExtent` to 120, hot reload, look at a wide window | I predict the event cards will become shorter because the grid items will have a height of 120 pixels instead of 200 pixels. Some of the card content may overflow. | The cards became shorter. Several cards displayed yellow-and-black overflow warnings at the bottom, with content extending beyond the cards. | Yes |
| c. With 120, run `flutter test test/screens/events_screen_test.dart`: which test fails, and with which message? | I predict the test checking the wide grid layout will fail because the grid's main axis extent is 120 instead of the expected 200. | The test `wide width uses a GridView` failed. The error reported `A RenderFlex overflowed by 76 pixels on the bottom`. The test framework detected 6 exceptions. | Partly |
