#!/bin/bash
# Run inside Ubuntu (WSL). Edit the email line first.
sudo apt update && sudo apt install -y git curl jq python3
git config --global user.name "Prashant Janghu"
git config --global user.email "YOUR_ID+prashantjanghu-dev@users.noreply.github.com"
cd ~
git clone https://github.com/prashantjanghu-dev/DeveloperPortfolio.git
echo "Cloned. Now copy the CONTENTS of the DeveloperPortfolio folder from this ZIP into ~/DeveloperPortfolio"
