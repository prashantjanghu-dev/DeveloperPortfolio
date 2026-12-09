#!/bin/bash
# Run from inside ~/DeveloperPortfolio before evaluation.
echo "--- Unfilled placeholders (must be empty) ---"
grep -rn "<<FILL" --include="*.md" --include="*.html" . || echo "None found. Good."
echo; echo "--- Scripts executable? ---"; ls -l ShellScripts/*.sh
echo; echo "--- Required files ---"
for f in .gitignore README.md Linux/system_profile.md Linux/commands_output.txt ShellScripts/sysinfo.sh ShellScripts/backup.sh ShellScripts/sysinfo_output.txt API/github_profile.json API/sample_posts.json API/api_summary.md Portfolio/resume.pdf Portfolio/learning_roadmap.md Screenshots/backup_demo.png Screenshots/github_profile.png Screenshots/linkedin_profile.png index.html; do
  [ -e "$f" ] && echo "OK       $f" || echo "MISSING  $f"
done
echo; echo "--- Commit count (need 8+) ---"; git log --oneline | wc -l
echo; git log --oneline
