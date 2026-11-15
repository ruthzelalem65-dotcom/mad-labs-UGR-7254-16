\# Task 8 — Settings Design Decisions



\## Decision 1: How does the user open Settings?



Settings opens from the drawer, which is accessible from every tab.



Reason: The drawer is shared by all four tabs, so users can reach Settings without adding another bottom navigation item.



\## Decision 2: Which navigator is used?



Settings uses the root navigator.



Reason: The Settings screen should cover the entire tab shell, including the bottom navigation bar. Using the root navigator allows it to open above the shell.

