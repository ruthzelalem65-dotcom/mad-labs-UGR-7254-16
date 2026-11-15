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

Task 4 — ProfileScreen: responsive layout

| Step | Prediction | What you saw | Same?
| a. Run the profile screen tests before building the screen | I predict the tests will fail because the starter ProfileScreen only displays the logo and does not contain the required profile information. | The tests failed because the name, statistics, actions, and orientation labels were missing. | Yes |
| b. Build the ProfileScreen and run the tests again | I predict all three tests will pass when the required profile information, portrait and landscape layouts, and responsive design are implemented. | All three tests passed. The screen displayed the required profile information, detected portrait and landscape orientations, and fitted within a 320px-wide screen without overflow. | Yes |
| c. Run `flutter analyze` | I predict Flutter will check the Dart files and report any code issues. | The first analysis reported two informational suggestions. After correcting the suggestions in `profile_screen.dart`, no analysis issues remained in that file. One informational suggestion remains in the teacher's test file. | Partly |

Task 5 — Check an assistant's layout code

| Step | Prediction: what will you see? | What you saw | Same? |

| a. Run `flutter analyze` on the original ScheduleRow code | I predict the analyzer will report an error because the `FilledButton` constructor does not accept `minWidth`. | The analyzer identified the invalid `minWidth` argument in `FilledButton`. | Yes |
| b. Correct the button sizing and layout, then run `flutter analyze` again | I predict the compile error will disappear after replacing `minWidth` with `FilledButton.styleFrom(minimumSize: const Size(72, 40))` and giving the course details available space using `Expanded`. | The ScheduleRow code no longer had compile errors. One informational suggestion remained in the unrelated ProfileScreen test file. | Yes |
| c. Run `flutter test test/exercises/schedule_row_test.dart` | I predict the widget test will pass without a layout overflow when a long course name is displayed at 320px width. | The ScheduleRow widget test passed, and no exception or layout overflow was reported. | Yes |
| d. Review the original assistant answer and identify incorrect lines and explanations | I predict I will need to compare the original code with Flutter's documentation and analyzer feedback to identify incorrect code and explanations. | The original `schedule_row.md` file was not available in my local project, so I could not complete a line-by-line review of the saved answer. | No |

Task 6 — NoteCard: your own design

| Step | Prediction: what will you see? | What you saw | Same? |
| a. Run the NoteCard preview at 360px | I predict the card will display the title, body, tags, and edited date. The title will stay on one line, the body will show a maximum of three lines, and the tags will wrap if necessary. | The title was shortened with an ellipsis, the body displayed a maximum of three lines, and the tags and edited date remained visible. | Yes |
| b. Run the preview at 900px | I predict the card will remain centered and will not become wider than 560px. | The card stayed at a reasonable width instead of stretching across the entire screen. | Yes |
| c. Run `flutter test test/exercises/note_card_test.dart` | I predict all tests will pass, including the tests for the pin icon, long text, tags, dates, and card width. | All NoteCard tests passed, including the long-text and overflow tests at 320px, 360px, and 900px. | Yes |
task 6 — Self-check: widget choices

The two rows that can overflow are the title row and the tags/date row.

- The title row needs an Expanded widget around the title Text so the title cannot push the pin icon off the card.
- The tags/date row needs an Expanded widget around Wrap so the tags can wrap onto another line while keeping the date visible.
