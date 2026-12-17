# Brief: StreakWar (workout challenges between friends, English only)

Read AGENT_BRIEF.md first: its tools, rules and final report all apply, except where
this file says otherwise. The app talks to a test backend: the accounts and workouts you
create are test data.

## Your account
- Get a number with `adb shell date +%s` and keep its last 6 digits: that is <N>.
- E-mail `success+<persona>-<N>@simulator.amazonses.com`, username `<persona>_<N>`,
  password `Tester-<N>-Streak`. Use these instead of the fixed address in AGENT_BRIEF.md,
  which is already taken after the first run.
- Create it with the e-mail form. Never use the Google or Facebook buttons.

## Your goal, as your persona
1. Create the account and reach the Home tab.
2. Log one workout by hand. Is it clear what it counted for?
3. On the Challenges tab, create one challenge (Together or 1v1) and find the code you would
   send to a friend. No friend will join: look at how the app shows that you are waiting.
4. Join one public challenge from Discover and find your place in it.
5. Open Leaderboard, Profile and the connected devices screen.
6. Sign out, then sign in again with the same account. Is your workout still there?

## Out of scope
- Buying Pro. Connecting Strava or Health Connect: open the screen, do not connect.
- Photos and videos: the emulator's gallery is empty.
- Sending a nudge, message or comment to an account you did not create.
- Delete account.
- The app is English only and always dark. Do not report missing translations or a missing
  light theme.

## Look closely at
- Text cut off or overlapping at your font size, above all in the tab bar, the workout form
  and the leaderboard rows.
- Fields or buttons hidden by the keyboard on sign-up and on the workout form.
- A number (points, streak, rank) that differs between two screens. Give both screenshots.
- A button that does nothing or fails with no message.
