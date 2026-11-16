\# Week 5 — Prediction Tables



\## Task 0, Question 3(d): Renaming Notes to NoteList



| Check | My prediction |

|---|---|

| Will `flutter analyze` pass? | No. |

| Why? | The generated file still contains the old class and provider names based on `Notes`. Renaming the source class without regenerating the code will cause a mismatch. |

| What might the error say? | The generated class `\_$NoteList` cannot be found because the generated file still declares `\_$Notes`. |


### Actual result

`flutter analyze` did not pass after renaming `Notes` to `NoteList`. It reported two issues: `extends_non_class` and `override_on_non_overriding_member`.

After restoring the original class name `Notes`, `flutter analyze` passed with `No issues found!`.

My prediction was correct.
## Task 2 — Notes and Provider State

### Experiment A: Switching tabs

| Check | My prediction | Actual result |
|---|---|---|
| What happens after adding a note, switching to Profile, then returning to Notes? | The note will still appear because the provider state is shared through the root ProviderScope. | The note remained visible after switching to Profile and returning to Notes. |

### Experiment B: Changing ref.watch to ref.read

| Check | My prediction | Actual result |
|---|---|---|
| What happens when `ref.watch(sortedNotesProvider)` is changed to `ref.read(sortedNotesProvider)` and a new note is added? | The list will not automatically update because `ref.read` does not subscribe to provider changes. | The new note did not appear immediately. |
| What happens after restoring `ref.watch`? | The screen will automatically update when the provider changes. | The new note appeared immediately after restoring `ref.watch` and adding the note again. |

### Explanation

Notes remain available when switching tabs because their state is managed by the Riverpod provider under the root ProviderScope, rather than being stored only inside the Notes screen widget.

`ref.watch` subscribes to provider changes and rebuilds the screen when the data changes. `ref.read` retrieves the current value without subscribing, so the screen does not automatically rebuild when a new note is added.