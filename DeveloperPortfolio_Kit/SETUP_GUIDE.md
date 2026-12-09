# DeveloperPortfolio: Step-by-step guide

Everything in the `DeveloperPortfolio/` folder of this ZIP is a ready-made file. Files marked with `<<FILL: ...>>` need YOUR own values (hardware specs, program, batch, certification, track). Nothing else is personal-data-sensitive: all paths stay inside the Linux (WSL) home, so your Windows files are never shown.

## Step 1: Install WSL2 (Windows)
1. PowerShell as Administrator: `wsl --install`, then restart.
2. Open "Ubuntu" from the Start menu, create a username and password.
3. Stay in the Linux home (`cd ~`). Never `cd /mnt/c`.

## Step 2: Set up and clone
1. In Ubuntu, create a helper copy of the ZIP contents. Easiest: type `explorer.exe .` inside `~`, then drag the unzipped `_helpers` folder and `DeveloperPortfolio` contents in.
2. Edit your email in `_helpers/01_setup_wsl.sh` (use your GitHub no-reply email from GitHub > Settings > Emails), then run `bash _helpers/01_setup_wsl.sh`.
3. Copy the CONTENTS of the ZIP's `DeveloperPortfolio/` folder into the cloned `~/DeveloperPortfolio/` (including the hidden `.gitignore`):
   `cp -r <path-to-unzipped>/DeveloperPortfolio/. ~/DeveloperPortfolio/`
4. For `git push`, log in with a Personal Access Token as the password, or install `gh` and run `gh auth login`.

## Step 3: Q1 (Linux)
1. `cd ~/DeveloperPortfolio && bash ../_helpers/02_capture_linux_outputs.sh` (adjust the path to where `_helpers` is). This creates `Linux/commands_output.txt` and prints the values for your table.
2. Open `Linux/system_profile.md` (`nano Linux/system_profile.md`) and replace each `<<FILL: ...>>`.
3. Storage type: WSL shows a virtual disk. Check Task Manager > Performance > Disk for SSD/HDD.

## Step 4: Q2 (Shell scripts)
```bash
chmod +x ShellScripts/*.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh                       # prints usage
./ShellScripts/backup.sh /nonexistent          # prints error
./ShellScripts/backup.sh ~/DeveloperPortfolio  # success: screenshot this
```
Screenshot (Win+Shift+S), crop to the terminal only, save as `backup_demo.png` and drag into `Screenshots/` via `explorer.exe .`.

## Step 5: Q3 (API)
```bash
curl -s https://api.github.com/users/prashantjanghu-dev > API/github_profile.json
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
curl -s https://jsonplaceholder.typicode.com/posts > API/sample_posts.json
cat API/sample_posts.json | jq length
curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/prashantjanghu-dev
curl -s -o /dev/null -w "%{http_code}\n" https://api.github.com/users/this-user-does-not-exist-xyz
python3 API/fetch_profile.py
```
Then reword `API/api_summary.md` in your own words.

## Step 6: Q4 (Portfolio)
1. Roadmap: fill `Portfolio/learning_roadmap.md`.
2. Resume: finish the resume draft, export as a one-page PDF, copy to `Portfolio/resume.pdf`.
3. Profiles: follow the checklist (photo, bio, profile README repo named `prashantjanghu-dev`, pin DeveloperPortfolio, LinkedIn project entry). Save `github_profile.png` and `linkedin_profile.png` in `Screenshots/`.
4. Website: fill the `<<FILL>>` parts in `index.html`, push, then Settings > Pages > Deploy from a branch > main > / (root).

## Step 7: Commit after each question
Use `_helpers/03_commit_steps.sh` as a list of the exact commit commands. Copy them one at a time, in order.

## Step 8: Before evaluation
Run `bash _helpers/04_check_before_submit.sh` from the repo folder. It flags unfilled placeholders, missing files and non-executable scripts. Keep terminal, GitHub repo, Pages site, LinkedIn and your GitHub profile open.

## Honest note
This is an individual assignment. Treat the text as a draft: put the API summary and roadmap in your own words and be ready to explain every command and script to faculty.
