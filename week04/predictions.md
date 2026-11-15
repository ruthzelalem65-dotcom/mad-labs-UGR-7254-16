Task 1 — Named routes demo

| Step | Prediction | What you saw | Same? |
| a. Open `/events/42` directly | The Event 42 screen will show Career fair. | The home page appeared instead. Navigating through All events and selecting Career fair opened Event 42 — Career fair. | No |
| b. Press Back twice from Event 42 | First, the Events list will appear; then the home page. | Back returned to the Events list, then the home page. | Yes |
| c. Open `/events/abc` directly | The Unknown route screen will show No screen for /events/abc. | The home page appeared instead. | No |

Task 2 — Event detail and navigation

| Step | Prediction | What you saw | Same? |
| a. Open an event from the Events screen | The event detail screen will open and display the event information, with Share, Add to calendar, Bookmark, and Register controls. | The event detail screen opened and displayed the event information and controls. | Yes |
| b. Check the bottom navigation bar while the detail screen is open | The bottom navigation bar will remain visible. | The bottom navigation bar remained visible while the detail screen was open. | Yes |
| c. Switch between Events and Profile while the detail screen is open | I predict that switching tabs will return me to the selected tab, while the event detail screen will remain in the Events navigation stack. | The bottom navigation bar was visible, allowing me to switch tabs. | Yes|
Task 3 — Four navigation branches

| Step | Prediction | What you saw | Same? |
| a. Remove the Notes destination from the bottom NavigationBar | Lost & found will move into the third position, and Profile will move into the second position. | Lost & found appeared as the third destination, and Profile moved into the second position. | Yes |
| b. Check the Profile destination after removing Notes | Profile will still navigate to `/profile`; changing its position in the NavigationBar will not change its route. | Profile continued to navigate to `/profile`. | Yes |
| c. Restore the Notes destination | The four destinations will return to their original order: Events, Notes, Lost & found, Profile. | All four destinations appeared in their original order again. | Yes |
Task 4 — Prediction Table

| Step | Prediction: What will happen? | What I observed | Same? |
| 1. Tap an event card | The event detail screen will open and display the selected event's information. The bottom navigation bar will disappear. Pressing Back will return to the events screen. | The event detail screen opened and displayed the event information. The bottom navigation bar was hidden. Pressing Back returned to the events screen. | Yes |
| 2. Open `/events/nope` | Since no event has the ID `nope`, the app will display an `Event not found` message. | The app displayed `Event not found`. | Yes |
| 3. Open `/nothing` | Since `/nothing` does not match any registered route, the app will display the custom error page with the message `No route for /nothing`. | The app displayed `No route for /nothing`. | Yes |

Task 5 — Drawer

| Step                                                              | Prediction                                                                                                                                                                             | What you saw                                                                                                  | Same? |
| ----------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- | ----- |
| a. Remove the line that closes the drawer, open About, press Back | About will open, but the drawer will remain open because it was not closed before navigation. When I press Back, the About screen will disappear and the drawer will still be visible. | About opened. After pressing Back, the drawer remained open because the line that closes it had been removed. | Yes   |

Task 6 — Return a result

| Step                                                                                                         | Prediction                                                                                                                                       | What you saw                                                                              | Same? |
| ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------- | ----- |
| a. Edit the name to Hana Tadesse. What does the address end with on the edit page the next time you open it? | The address will end with `/profile/edit?name=Hana+Tadesse`. The space in the name will be encoded as `+`.                                       | The edit page receives the current name through the `name` query parameter.               | Yes   |
| b. Open the edit page and press back. What does push return?                                                 | `context.push<String>()` will return `null` because pressing Back does not return a saved name. The original profile name will remain unchanged. | Pressing Back returns without a new name, so the original profile name remains unchanged. | Yes   |

### Task 7 — Upcoming and Past tabs

| Step | Prediction | What I saw | Same? |
|---|---|---|---|
| a. Open the Events screen | I expect to see two tabs named Upcoming and Past. | The Events screen displayed the Upcoming and Past tabs. | Yes |
| b. Open the Upcoming tab | I expect to see only events whose dates are in the future. | The Upcoming tab displayed upcoming events. | Yes |
| c. Open the Past tab | I expect to see only events that have already happened. | The Past tab displayed past events. | Yes |
| d. Check the layout when a tab has no events | I expect an appropriate empty-state message. | The app displays a message when the selected event list is empty. | Yes |