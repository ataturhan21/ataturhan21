# What is proven

Each claim about this profile page, with its proof. The tests are in [`tests/test_profile.py`](https://github.com/ataturhan21/ataturhan21/blob/main/tests/test_profile.py), and [GitHub Actions](https://github.com/ataturhan21/ataturhan21/actions/workflows/profile-checks.yml) runs them. `./start.sh` runs the same checks on a fresh clone.

| Claim | Proof | State |
| --- | --- | --- |
| The portfolio linked from the profile is live | `curl -sI https://ataturhan21.github.io/` answers HTTP 200 | proven |
| Every local picture on the page exists | `test_local_images_exist` | proven |
| The links between sections lead to a section | `test_section_links_target_profile_page_anchors` | proven |
| The daily update changes only the last line | `test_toggle_round_trip_preserves_every_other_byte`, `test_current_readme_round_trips` | proven |
| The banner loads nothing from other sites | `test_banner_needs_no_fetches_or_fonts` | proven |
| The stats card loads nothing from other sites and runs no script | `test_stats_cards_need_no_fetches_or_scripts` | proven |

## Not proven yet

| Claim | What is missing | State |
| --- | --- | --- |
| Roles, education, grades, honors and skills | They are the owner's own statements; no test can check them | not proven |
| The linked projects do what their descriptions say | Each project keeps its own proof page; this repository does not test them | not proven |
| The activity and LeetCode cards show current numbers | Other websites draw them; no test compares the numbers | not proven |
| The stats card shows today's numbers | It shows the numbers of the date printed on it; nothing refreshes them yet | not proven |
