#!/bin/sh
echo "Updating main repo"
cd ~/.vim && git pull
echo ""
echo "Syncing plugins to the lockfile"
nvim --headless "+packupdate! ++lockfile" +qa
echo ""
echo "To fetch newer plugin versions: :packupdate in nvim, review, :w, commit nvim-pack-lock.json"
