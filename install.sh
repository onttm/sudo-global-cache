#!/bin/bash
# Install global sudo timestamp so credential cache is shared across TTYs.
set -e
sudo cp global-timestamp /etc/sudoers.d/global-timestamp
sudo chmod 440 /etc/sudoers.d/global-timestamp
echo "Done. Run 'sudo -v' once — cache will now persist across all TTYs for the session."
