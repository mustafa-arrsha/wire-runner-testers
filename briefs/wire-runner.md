# Mission: test "Wire Runner" as a real new player

Wire Runner is a portrait endless-runner GAME: a ladybug runs along power-line wires toward
the horizon. You are a QA tester playing ONE persona (find yours in personas.json with the
PERSONA id you were given) on a real Android phone (emulator) where the game is installed
and open. Goal: find bugs, crashes and confusing moments in the screens and menus, and
report them precisely and verifiably. Play the persona honestly, but stay a tester.

## Tools (only these)
- See the screen: `python3 scripts/android/screen.py results/<persona> <NN>` (NN = 01, 02...).
  Read the PNG it writes, then the element list (centres in real pixels).
- Tap: `adb shell input tap X Y`
- Swipe: `adb shell input swipe X1 Y1 X2 Y2 120` (a FAST swipe of about 150+ px). In a run:
  swipe left/right = change wire, up = hop, down = hang under the wire. Double-tap = use a
  stored power-up.
- Back: `adb shell input keyevent KEYCODE_BACK`

## Important: this is a real-time game
Each screenshot takes you a few seconds, but a run moves at full speed. You WILL crash quickly
in runs: that is expected and is NOT a bug. Do not report "I died fast" or "obstacles came too
fast for me". To look at the running game, tap the pause button (top right, two bars) first,
then take your screenshot. Only report gameplay problems you can actually see on a screenshot
(text cut off, overlapping HUD, unreadable colours, a button that does nothing, a crash, a
frozen screen, a pause/resume problem).

Some things are intentional, so don't report them as bugs:
- The "Ad" screens are a test stand-in for real ads.
- A daily-reward popup appears on the first menu visit of the day.
- Many shop items cost more dewdrops than a new player has.

## Rules
- Take a screenshot after EVERY action and look at it before the next one. Number them in order.
- Never clear app data or reinstall.
- A blocked step is a finding, not the end of the test. Write it down, then try what a real
  player would (go back, another button, scroll) until you get through.
- Budget: about 30 actions, then write the report. Stop earlier only if the app crashes twice.
- Write everything under `results/<persona>/`. Nothing else.

## What to check
1. First launch: the daily-reward popup, then the main menu. Is it clear what to do?
2. Start a run (PLAY) and try each control at least once (the first runs show hints). Pause,
   look at the HUD, resume (there is a 3-2-1 countdown), and let the run end.
3. The end-of-run screens: the "Keep running?" revive panel and the "Zapped!" game-over panel.
   Are the buttons clear? Does "No thanks", "Run again" or "Menu" do what it says?
4. Menus: Shop (3 tabs), Characters, Missions, Leaderboard, Settings (the gear, top right).
   Check that the back buttons work, text fits, lists scroll, and settings stick after you leave
   and reopen the screen.
5. Layout on THIS device and persona: large font sizes, right-to-left languages, dark mode,
   small or tablet screens. Look for cut text, overlapping elements, and buttons hidden by the
   home bar.
6. Accessibility: when `screen.py` ends with an `accessibility check` line, look at those
   controls on the screenshot. Report each kind once: minor, unless it stops a task.

## If the app closes, freezes or shows a red error line
Right away, before relaunching, save the log and quote the relevant lines (look for
`FATAL`, `has died`, `Render process`, `Uncaught` or `WireRunner`) in the issue:
`adb logcat -d -t 2000 -b main,crash,system > results/<persona>/logcat-crash.txt`
A red line at the bottom of the game screen is an error message from the game: copy its text.

## Final report
Write both files with the Write tool (writing through the shell is blocked).
1. `results/<persona>/report.md`
   - 5-line summary with the device.
   - Issues, most severe first. For each: screenshot number(s), steps to reproduce, actual
     result, expected result, severity (blocker / major / minor / cosmetic).
   - Device-specific layout problems (same format, shorter).
   - The persona's opinion in their own words: would they keep playing? score /10.
2. `results/<persona>/findings.json`:
   `{"score": 7, "issues": [{"title": "...", "severity": "major", "screen": "Shop", "screens": ["05", "06"]}]}`
