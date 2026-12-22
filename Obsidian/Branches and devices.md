# Branches and devices

| Branch | Purpose |
| --- | --- |
| `workstation` | Shared baseline and the workstation checkout |
| `laptop` | Follows `workstation` and adds laptop-specific settings |
| `main` | Original branch, kept as a reference during the trial |

Make changes that both machines should receive on `workstation`. Laptop-specific changes go on `laptop`, including the external display mirror. Keep laptop-only commits small so it is easy to review what differs. The workstation monitor layout also lives on the baseline, so changes to that layout can overlap with the laptop's rules.

Once the branches are published with upstreams on `origin`, update the workstation with:

```sh
git switch workstation
git pull --ff-only
```

On the laptop, start with a clean working tree and run:

```sh
git switch laptop
git pull --ff-only
git merge origin/workstation
```

The pull updates the laptop branch from its own upstream and fetches the shared branch in a standard clone. The merge brings in shared commits. Resolve overlapping monitor or Dux changes against the intended settings for the laptop. After integrating and testing, push `laptop` if you want the updated branch available on another machine.

```sh
git diff workstation...laptop
```

Run this with an up-to-date local `workstation` ref to see the laptop branch's changes since the branches diverged. Substitute `origin/workstation` if you are comparing against the published baseline.
