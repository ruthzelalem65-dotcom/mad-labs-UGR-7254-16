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