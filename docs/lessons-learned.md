# Lessons Learned

These lessons came from operating a daily AI talent report.

## 1. Do not depend on Google News RSS

In some networks, direct Google News RSS access times out. Multiple failed queries against the same domain should count as one domain failure, not multiple source failures.

**Fix:** use fixed domestic RSS feeds first and count failures by domain.

## 2. launchd has a minimal PATH

A scheduled job may not find `node` or `lark-cli`, even though the same command works in a terminal.

**Fix:**

- Set `PATH` in the runner.
- Prefer absolute paths for `CODEX_BIN` and `LARK_BIN`.

## 3. Start before the delivery time

Research and report generation can take several minutes. If stakeholders expect a 09:30 message, start at 09:15.

**Fix:** schedule generation earlier and use a timeout.

## 4. Make Feishu sending opt-in

A report generator should not send messages by accident.

**Fix:** default to local output; require `SEND_TO_FEISHU=1`.

## 5. Separate generation from credentials

The prompt and report logic are reusable; the Feishu profile and chat ID are private.

**Fix:** use environment variables and keep credentials out of the repository.

## 6. Deduplicate events, not headlines

The same move can appear in many outlets.

**Fix:** maintain an event index using `company|person|event|date` and `skill|scenario`.

## 7. Prefer no news over weak news

A report padded with generic AI news is less useful than a short report with verified talent signals.

**Fix:** require role, company, source, and recruiting implication before inclusion.

## 8. Keep private runtime data out of open source

Never publish local logs, message IDs, chat IDs, Feishu profiles, or full historical internal reports.

**Fix:** publish templates, prompts, generic scripts, and sanitized examples.
