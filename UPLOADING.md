# Uploading the library

Keep the existing repository:
[PolaronFormalization/PolaronLibrary](https://github.com/PolaronFormalization/PolaronLibrary).
Put this update on a new branch, then merge it after GitHub's verification passes.

## 1. Unzip the download

Find the extracted `PolaronLibrary` folder containing `lean-toolchain`,
`lakefile.toml`, `MathPhys`, and `Froehlich`. The commands below assume it is
`~/Downloads/PolaronLibrary`; adjust `POLARON_SOURCE` if Finder extracted it
somewhere else.

## 2. Make a separate checkout and copy the update

This creates a new working folder and keeps your current local checkout intact.
Run these commands in Terminal:

```bash
POLARON_SOURCE="$HOME/Downloads/PolaronLibrary"
POLARON_TARGET="$HOME/PolaronLibrary-release"

git clone https://github.com/PolaronFormalization/PolaronLibrary.git "$POLARON_TARGET" &&
cd "$POLARON_TARGET" &&
git switch -c library-release
```

Copy the extracted release into this checkout:

```bash
test -f "$POLARON_SOURCE/lean-toolchain" &&
test -e "$POLARON_TARGET/.git" &&
rsync -a --delete --exclude='.git' --exclude='.lake' \
  "$POLARON_SOURCE/" "$POLARON_TARGET/"

git diff --stat
git status --short
```

`rsync` preserves Git history and any local Lean dependency cache. Its `--delete`
option removes files absent from the release, so the
target must be the dedicated repository folder specified above.

**To use an existing checkout instead:** set `POLARON_TARGET` to that folder,
run `git status --short` there, and continue only when it is clean. Commit or
save any local changes first, because copying the release replaces files and
removes files absent from the download. Then run `git switch -c
library-release` and the copy commands above; skip `git clone`.

## 3. Commit and push the branch

From the target repository folder:

```bash
git add -A &&
git commit -m "Release the verified polaron library" &&
git push -u origin library-release
```

GitHub will run **Verify Lean library** automatically. Open the branch's pull
request into `main`, review the changes, and merge once that check passes:

[Open the comparison on GitHub](https://github.com/PolaronFormalization/PolaronLibrary/compare/main...library-release?expand=1).

These commands preserve the existing history and do not require a force push.

## Repeat the verification locally

The release includes its recorded results in `VERIFICATION.md` and
`verification/result.json`. With Lean/Elan and Python 3 available, reproduce
the check from the repository root:

```bash
lake exe cache get &&
python3 scripts/verify.py --clean
```

This uses the pinned toolchain and dependencies, rebuilds every library module,
treats build warnings as failures, and audits every library declaration.
It updates `verification/result.json` and `verification/build.log` with the
local run. The GitHub workflow runs the same command.

If `lake` is unavailable, install Lean using the
[official Lean setup instructions](https://lean-lang.org/install/) or let the
GitHub workflow perform the verification after the branch is pushed.
