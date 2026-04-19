# sudo-global-cache

Configures `sudo` to share its credential cache across all TTYs by setting `timestamp_type=global`.

By default, `sudo` caches credentials per-TTY. This means running `sudo -v` in one terminal doesn't carry over to other shells or tools that run commands in a separate process (e.g. Claude Code, tmux panes, scripts). This drop-in fixes that.

## Install

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/onttm/sudo-global-cache/master/install.sh)
```

Then authenticate once:

```bash
sudo -v
```

All TTYs and subprocesses will share the cache for the rest of the session.

## What it does

Installs `/etc/sudoers.d/global-timestamp` containing:

```
Defaults timestamp_type=global
```

## Manual install

```bash
git clone https://github.com/onttm/sudo-global-cache.git
cd sudo-global-cache
bash install.sh
```
