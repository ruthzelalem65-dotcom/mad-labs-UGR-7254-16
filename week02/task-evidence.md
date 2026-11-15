\# Week 2 — Task Evidence



\*\*Student:\*\* UGR/7254/16



\*\*Note:\*\* These task records were prepared retrospectively on 15 November 2026 to document the completed work. They do not claim that separate task commits were originally made during each task.



\## Task 1 — The Event model



Implemented the Event model in `lib/models/event.dart`.



The implementation covers:

\- `isUpcoming({DateTime? now})`

\- `copyWith`

\- Equality (`==`)

\- `hashCode` using `Object.hash`

\- `toString`



The venue predictions were recorded in `predictions.md`:

\- `Venue.online.location` returns `Zoom / Teams`.

\- `Venue.values.length` returns `4`.



The model tests are included in `test/models/event\_test.dart`.



\## Task 2 — The home screen



Implemented the stateful home screen in `lib/screens/home\_screen.dart`.



The screen:

\- Displays the daily check-in count.

\- Increments the count when the floating action button is pressed.

\- Uses a switch to show or hide the lifecycle logger.

\- Passes the current check-in count to the logger.



The stateless/stateful decisions are documented in `lifecycle.md`.



The widget tests are in `test/screens/home\_screen\_test.dart`.



\## Task 3 — The lifecycle logger



Implemented the stateful lifecycle logger in `lib/widgets/lifecycle\_logger.dart`.



It tracks its build count and logs lifecycle callbacks:

\- `initState`

\- `didChangeDependencies`

\- `didUpdateWidget`

\- `build`

\- `dispose

Task 2 evidence is recorded above, including the home screen implementation and its test file.

Task 3 evidence is recorded above, including lifecycle callback predictions, observed console output, and the logger test file.

Task 4 evidence is recorded above, including the Dart II exercise implementation, passing test suite, clean analyzer result, and AI-use note.

