# Publishing Hypurr on GitHub

## Choose the owner

| Destination | When it fits |
| --- | --- |
| Personal account | You own the code and assets and expect to be the only person running the project. This is the simplest default for a solo KWoC project. |
| Company GitHub organization | The company owns the code or the project needs company-managed access and continuity. Get explicit authorization for public release and for the license. |
| Dedicated project GitHub organization | You own the code and want multiple maintainers, team permissions or an easier handoff. Invite maintainers using their own accounts. |

The KWoC mentor manual requires GitHub merge access. It does not specify a personal or organization namespace. Pick the namespace based on ownership and who will actually maintain the project. [KWoC 2026 mentor manual](https://drive.google.com/file/d/15G1FL7dN8RhcO_rH_APYL78BOX-JexaR/view?usp=sharing), [GitHub repository roles](https://docs.github.com/en/organizations/managing-user-access-to-your-organizations-repositories/managing-repository-roles/repository-roles-for-an-organization)

## Before making it public

1. Confirm who owns the code, icons and other assets, and who can approve redistribution. Verify the project name and branding for public use. Keep any upstream notices and required attributions.
2. Add the approved open-source `LICENSE` and update the README. MIT is a simple option for a project you fully own and can license. If the code came from an existing repo, check its license and preserve applicable terms. A public GitHub repository does not itself grant an open-source license. [GitHub licensing guide](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/licensing-a-repository), [MIT license](https://choosealicense.com/licenses/mit/)
3. Start from the original Git checkout if it exists and the history can be published. Copy these changes there and review the history for private information before moving it. This folder is a snapshot with no `.git` directory. Starting Git from it creates new history and carries over only the files you stage. A GitHub transfer can preserve issues, PRs and repo history if you are moving the original repository itself. [GitHub repository transfer](https://docs.github.com/en/repositories/creating-and-managing-repositories/transferring-a-repository)
4. Review the staged files, and review any history you intend to publish, for tokens, signing files, personal data, internal-only assets and generated output. Keep `pubspec.lock` with the app. `.gitignore` covers local settings, signing files, build output and `graphify-out/`.

## Set up the destination

- Use `main` as the default branch and enable Issues. Create a public project discussion channel and put its URL in the README and the KWoC form. Publish the [starter issues](../MAINTAINERS.md#starter-issues). List the lead and any backup maintainer by GitHub handle. Provide a private contact for conduct or security reports.
- Turn on GitHub’s [private vulnerability reporting](https://docs.github.com/en/code-security/how-tos/report-and-fix-vulnerabilities/configure-vulnerability-reporting/configure-for-a-repository). Give contributors fork and PR access. Give merge access to project maintainers and reserve admin access for the owner or designated admins.
- After the first green CI run, protect `main` with pull requests and the **Analyze and test** status check. Block force pushes and branch deletion. Require one approving review when a second eligible reviewer is available. GitHub does not let PR authors approve their own PRs, so a solo maintainer should leave the required approval count at zero if they need to merge their own changes. [GitHub rulesets](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/available-rules-for-rulesets)
- Recheck setup instructions from a fresh checkout. Run the manual Android artifact workflow and do a phone smoke test before offering an APK to contributors. Set final Android and iOS identifiers and distribution signing if you later ship store builds.

## KWoC registration details

Use **Hypurr** as the project title if the name is approved. A short description for the form is “A Flutter app that shows live Hyperliquid mid prices. Starter tasks cover price parsing, widget tests and connection recovery.” Suggested tags are `Flutter`, `Dart`, `WebSocket`, and `mobile`. Use the final repository URL, its README URL and the dedicated public channel URL. Submit through **Mentor Sign-up** on the [KWoC website](https://kwoc.kossiitkgp.org/).
