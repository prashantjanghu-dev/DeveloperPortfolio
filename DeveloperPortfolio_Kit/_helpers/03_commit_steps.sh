#!/bin/bash
# Run one block at a time, in order, from inside ~/DeveloperPortfolio.
# Do NOT run this file in one go: you must fill placeholders and take screenshots between steps.
echo "Open this file and copy the blocks one by one."; exit 0

# 1
git add .gitignore Screenshots/.gitkeep && git commit -m "chore: add gitignore and project folder structure" && git push
# 2
git add README.md && git commit -m "docs: add project README" && git push
# 3  (after filling system_profile.md and running 02_capture_linux_outputs.sh)
git add Linux/ && git commit -m "docs: add system profile and Linux command outputs" && git push
# 4
chmod +x ShellScripts/*.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
git add ShellScripts/ && git commit -m "feat: add sysinfo and backup shell scripts" && git push
# 5  (after running ./ShellScripts/backup.sh ~/DeveloperPortfolio and saving Screenshots/backup_demo.png)
git add Screenshots/backup_demo.png && git commit -m "docs: add backup script demo screenshot" && git push
# 6  (after running the API commands, see SETUP_GUIDE.md)
git add API/ && git commit -m "data: add GitHub and JSONPlaceholder API responses and summary" && git push
# 7
git add Portfolio/resume.pdf && git commit -m "docs: add technical resume PDF" && git push
# 8  (after filling learning_roadmap.md)
git add Portfolio/learning_roadmap.md && git commit -m "docs: add personalised learning roadmap" && git push
# 9
git add Screenshots/ && git commit -m "docs: add GitHub and LinkedIn profile screenshots" && git push
# 10 (after filling index.html)
git add index.html && git commit -m "feat: add GitHub Pages portfolio website" && git push
