## Task 2 — Stateless or Stateful?

| Widget                                                | Stateless or stateful? | Why                                                                                                                      |
| ----------------------------------------------------- | ---------------------- | ------------------------------------------------------------------------------------------------------------------------ |
| CampusCompanionApp (`lib/app.dart`)                   | Stateless              | It does not own a value that changes while it is on screen.                                                              |
| HomeScreen (`lib/screens/home_screen.dart`)           | Stateful               | It owns `_checkIns`, which changes when the FAB is pressed, and `_showLogger`, which changes when the switch is toggled. |
| LifecycleLogger (`lib/widgets/lifecycle_logger.dart`) | Stateful               | It owns `_buildCount`, which changes whenever it builds.                                                                 |

## Task 3 — Lifecycle Predictions

## Task 3 — Lifecycle Predictions

| Step                  | Prediction (callbacks in order; card text)                                  | Console output                              | Same? |
| --------------------- | --------------------------------------------------------------------------- | ------------------------------------------- | ----- |
| Turn switch on        | `initState → didChangeDependencies → build`; Check-ins: 0 — built 1 time(s) | `initState → didChangeDependencies → build` | Yes   |
| Press FAB three times | `didUpdateWidget → build` three times; Check-ins: 3 — built 4 time(s)       | `didUpdateWidget → build` three times       | Yes   |
| Turn switch off       | `dispose`; logger disappears                                                | `dispose`                                   | Yes   |
| Turn switch on again  | `initState → didChangeDependencies → build`; Check-ins: 3 — built 1 time(s) | `initState → didChangeDependencies → build` | Yes   |
