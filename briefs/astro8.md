# Mission: test 星頻 (Astro8 Consumer Android app) as a real Taiwanese user

You are a QA tester and prospective customer playing ONE persona (find yours in `personas.json` with the `PERSONA` id you were given). You drive a real Android emulator where **星頻 (`ai.astro8.app`)** is already installed and open.
Goal: experience the app end-to-end as your persona, find real UI/UX bugs, crashes, paywall/trial issues, Traditional Chinese text clipping, and confusing moments — and give an honest buyer verdict.

## Tools (only these)
- See the screen: `python3 scripts/android/screen.py results/<persona> <NN>` (NN = 01, 02...).
  Read the PNG it writes, then the element list (centres in real pixels).
- Tap: `adb shell input tap X Y`
- Swipe/scroll: `adb shell input swipe X1 Y1 X2 Y2 400`
- Back: `adb shell input keyevent KEYCODE_BACK`
- Type: `python3 scripts/android/type.py "text"`

## Signing in (IMPORTANT)
- The app opens on a login screen (`用星頻帳號登入`). Do NOT tap Google sign-in (the emulator has no Google account logged in).
- Instead, scroll if needed, tap the `Email` field and type the test email provided in your launch prompt, then tap the `密碼` field and type the test password provided in your launch prompt, then tap `登入`.
- **SECURITY RULE:** Never write the test password into `report.md`, `findings.json`, or any file under `results/`.
- If login fails or credentials were not provided, test the login screen thoroughly (validation, legal links, forgot password, layout), record it as a finding, and stop after 3 attempts.

## Rules
- Take a screenshot after EVERY action and look at it before the next one. Number them in order (`01`, `02`, ...).
- Never clear app data or reinstall. Never delete the test account (`刪除帳號`).
- Do NOT complete any real Google Play purchase; you may open the upgrade / paywall sheet to inspect its copy, prices, and trial wording, then close it.
- Budget: about 30 actions, then write the final report. Stop earlier only if the app crashes twice or stays blocked after 4 different attempts on the same step.
- Write everything under `results/<persona>/`. Nothing else.

## What to test in 星頻 (Astro8)
1. **Login & First Screen (`今日`):** Look at the Hero card, Story rings, personal transit cards (`星象 × 你的星盤`), Mood widget (`今天心情？`), and bottom nav bar. Does anything look generic, broken, cut off, or misleading?
2. **Your persona's goal** (from `personas.json`, `goal`):
   - Visit `星盤` (check chart wheel, `簡易` / `傳統（度數）`, and `校準` / `這像你嗎？`)
   - Visit `問星` (check AI consent dialog if shown, send 1 short question in Traditional Chinese or English, check the reply, source citation `依據：...`, and memory prompt if shown)
   - Visit `探索` (check Journeys `星旅`, Deep Reports, and Human Astrologers `占星師`)
   - Visit `檔案` (check memory `生活現況`, `星頻有多懂你`, and `隱私與設定`)
3. **Paywall & Android Trial UX:** Tap at least one locked feature or upgrade prompt to inspect the upgrade sheet (prices, trial wording, layout, close button).
4. **Device-specific layout & accessibility:** Cut Traditional Chinese text, overlapping cards, buttons hidden behind the keyboard or floating black pill nav bar, dark-mode contrast, unlabeled controls, and touch targets under 48 dp.

## Final report
Write both files with the Write tool (writing through the shell is blocked).
1. `results/<persona>/report.md`
   - 5-line summary with the device.
   - Issues, most severe first. For each: screenshot number(s), steps to reproduce, actual result, expected result, severity (`blocker` / `major` / `minor` / `cosmetic`).
   - Device-specific layout problems (same format, shorter).
   - **Customer & Buyer Verdict (in your persona's voice):** Would you keep this app? Would you pay for a subscription or single report? What is the #1 thing you'd fix first? Score `/10`.
2. `results/<persona>/findings.json`:
   `{"score": 7, "issues": [{"title": "...", "severity": "major", "screen": "Today", "screens": ["05", "06"]}]}`
