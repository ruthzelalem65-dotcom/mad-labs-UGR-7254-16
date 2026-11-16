\# Task 4 — Bookmarks Design Decisions



\### 1. Shared state



I will use a `Set<String>` to store the IDs of bookmarked talks.



\*\*Reason:\*\* Each talk already has a unique ID, so I only need to store the IDs of bookmarked talks. A Set also prevents duplicate IDs.



\### 2. Widgets and state changes



`BookmarkCount`, `BookmarkButton`, and `SavedPage` will watch the shared bookmark provider. `BookmarkButton` will also change the state when the user taps it.



\*\*Reason:\*\* All three widgets need the same bookmark information so the count, icons, and Saved page stay synchronized. Keeping the state in one provider prevents each button from maintaining a separate flag.



\### 3. Feature-first folder structure



If bookmarks were part of Campus Companion, I would organize them as follows:



\- `Talk`: `features/bookmarks/domain/`

\- Bookmark provider: `features/bookmarks/data/`

\- `TalksPage`, `BookmarkButton`, `BookmarkCount`, and `SavedPage`: `features/bookmarks/presentation/`



\*\*Reason:\*\* The Talk model belongs to the domain layer, the provider manages application data and state, and the widgets belong to the presentation layer because they display information and handle user interactions.

