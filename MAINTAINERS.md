# Maintainers and KWoC

Hypurr’s roadmap builds on the current read-only price tracker. First, cover parsing and the price UI with offline tests. Then make connection status and recovery visible. After that, consider a searchable list and human-readable spot symbols. Keep starter work small enough to run and review with web or widget tests.

## KWoC 2026 eligibility

The mentor manual describes these requirements. [KWoC 2026 mentor manual, pp. 2–6](https://drive.google.com/file/d/15G1FL7dN8RhcO_rH_APYL78BOX-JexaR/view?usp=sharing)

- The mentor has merge access to at least one project on GitHub.
- Each project has more than two easy issues and at least one moderate issue.
- Each project has a dedicated public communication channel. Link it in the registration form. The manual discourages channels that require people to disclose a phone number.
- The repository has a descriptive README with setup, development and contribution instructions, and a place for possible work in the README or an issue.
- The project solves a real use case and shows existing development and a roadmap.
- The project has an open-source `LICENSE`.
- KWoC organizers approve the project.

Publish the starter issues and link the project’s public channel from the README before registration. A dedicated public GitHub Discussions area can be proposed as the channel. Confirm with the organizers if you are unsure whether it meets their requirement. Use the current event site for mentor sign-up and the official Discord’s `#queries` channel for current deadlines or program-specific questions. [KWoC 2026](https://kwoc.kossiitkgp.org/), [KWoC Discord](https://discord.gg/N5mbR2RDyw)

## KWoC dates and evaluations

| Milestone | Date |
| --- | --- |
| Mentor registration opens | December 1, 2026 |
| Student registration opens | December 5, 2026 |
| Coding starts | December 10, 2026 |
| Mid evaluations | December 31, 2026 |
| End evaluations | January 15, 2027 |
| Reports due | January 20, 2027 |
| Results | January 31, 2027 |

[Official timeline](https://kwoc.kossiitkgp.org/timeline)

The student manual calls for one meaningful PR by mid evaluations, two total by end evaluations, and a public blog report with project and PR links plus a summary of the work and what the student learned. The FAQ says stats count after merging and also mentions a weekly merged-PR requirement that the manual does not list. Confirm the merge cadence with KOSS before promising how contributions will count. The FAQ also says a person cannot participate as both mentor and student. [2026 student manual, pp. 9–10](https://drive.google.com/file/d/1aATiJBfuSxvz-0SjnheVAvdOyAhlXqQJ/view?usp=sharing), [official FAQ](https://kwoc.kossiitkgp.org/faq)

## Starter issues

Post these as individual GitHub issues and link them from the README or a project ideas issue. Use `good first issue` for the easy tasks and `help wanted` for the moderate task.

| Level | Issue | Acceptance criteria |
| --- | --- | --- |
| Easy | Show an empty price-list state | When there are no displayable symbols, show a readable empty state and cover it in a widget test. Normal price cards still render with a populated fixture. Start in `widgets/price_list.dart`. |
| Easy | Test `allMids` parsing | Add fixtures for representative symbol prices and a payload with no `mids` value. Assert the expected symbol-to-string map. Start in `data/models/price_model.dart`. |
| Easy | Cover price formatting on cards | Add widget tests for representative high, low and fractional prices, including the existing decimal precision boundaries. Start in `widgets/asset_price_card.dart`. |
| Moderate | Show when the price feed is reconnecting | Surface an interrupted connection, visibly distinguish stale prices from live data, and restore the live state after the next valid snapshot. Use a controlled stream test to cover interruption and recovery. Start with the remote data source, price BLoC and home screen. |

## Working with contributors

- Start with a small issue and agree on its expected behavior, test approach and communication cadence. Offer web or widget testing to contributors with limited disk space.
- Use issue threads for decisions and the public channel for ongoing project questions. Agree on availability up front. If someone hits a blocker, help narrow the next step or rescope together.
- Give feedback on draft PRs early. Explain the reason for requested changes, recognize work that landed well, and leave suggestions contributors can act on.
- Triage reports, link duplicates, give issues clear acceptance criteria, and record decisions in the relevant thread. Assign a backup maintainer if one is available.
- Before merging, check scope, behavior, CI results and credits for reused material. For Android or iOS changes, record which device or build was checked. Close linked issues and acknowledge contributors when their work lands.

These practices draw on the [GSoC mentor guide](https://google.github.io/gsocguides/mentor/), [Dhara Doshi’s experience mentoring GSoC](https://hackernoon.com/what-being-a-google-summer-of-code-mentor-taught-me-8c97aad503a5), and [Bartek Płotka’s maintainer guide](https://www.bwplotka.dev/2020/how-to-became-oss-maintainer/).

## Before opening participation

Follow the [publishing checklist](docs/publishing.md) to confirm ownership, assign maintainers, enable private reporting and configure branch rules. Verify the published links and get a green run of the Flutter checks before advertising the project to students.

README references are [Writing Kickass READMEs](https://bauva.com/blog/writing-kickass-readmes/), [Make a README](https://www.makeareadme.com/), and [How to Write Beautiful and Meaningful README.md](https://blog.bitsrc.io/how-to-write-beautiful-and-meaningful-readme-md-for-your-next-project-897045e3f991).
