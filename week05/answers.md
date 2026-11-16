&#x20;Task 0 — Read the structure and the generated code

&#x20;1. Layers



The files that import Flutter are:



\- `presentation/events\_screen.dart`

\- `presentation/event\_card.dart`

\- `presentation/event\_detail\_screen.dart`



The files that do not import Flutter are:



\- `data/events\_providers.dart`

\- `data/events\_providers.g.dart`

\- `data/events\_repository.dart`

\- `data/events\_repository.g.dart`

\- `data/sample\_events.dart`

\- `domain/event.dart`

\- `domain/event.freezed.dart`



The presentation layer imports Flutter because it contains screens and widgets that build the user interface. The data and domain layers handle data and business logic, so they do not directly depend on Flutter's UI framework.



&#x20;2. Repository connection



`EventsScreen` gets its events through the `eventsProvider`. In `events\_providers.dart`, the `events` provider watches `eventsRepositoryProvider` and calls `fetchAll()`.



The `eventsRepositoryProvider` is defined in `events\_repository.dart` by the `@riverpod` function `eventsRepository()`. That function 

returns `InMemoryEventsRepository()`, which is the actual implementation of the repository.



&#x20;3. Generated Riverpod code



(a) `notesProvider` is declared on line 20 of `notes\_notifier.g.dart`:



`final notesProvider = NotesProvider.\_();`



(b)The generated class is `\_$Notes`, declared on line 74 of `notes\_notifier.g.dart`. The actual `Notes` class is written in `notes\_notifier.dart`, on line 15, and extends `\_$Notes`.



(c)The `part` line is `part 'notes\_notifier.g.dart';` on line 5 of `notes\_notifier.dart`. It connects the source file to its generated code so both belong to the same Dart library.
## 4. Freezed generated methods

The `Note` class explicitly defines the `isEmpty` getter in `note.dart`.

Freezed generates additional methods in `note.freezed.dart`:

1. `copyWith` — creates a copy of a Note with selected fields replaced.
2. `operator ==` — compares two Note objects by their values.
3. `hashCode` — generates a hash value based on the object's fields.
4. `toString()` — returns a readable string representation of the Note.

We should never edit generated files directly because they are automatically produced from the original source and annotations. Manual changes can be overwritten the next time the code generator runs. We should change the original file and regenerate the code instead.

## 5. InheritedWidget and ProviderScope

**(a)** `MaterialApp.router` creates the app's Theme. In `app.dart`, it receives the theme through `theme: AppTheme.light`.

**(b)** In Week 3, `screens/check_in_screen.dart` uses `Theme.of(context).textTheme.titleLarge` on line 29. This accesses the theme provided higher in the widget tree.

**(c)** In `main.dart`, `ProviderScope` wraps `CampusCompanionApp` and stores the state of Riverpod providers so descendant widgets can access it. Like `InheritedWidget`, it makes shared information available through the widget tree, but Riverpod adds provider management, reactive updates, caching, and easier testing with overrides.

