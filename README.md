# FocusCLI

A simple Pomodoro timer that runs in the terminal. It is written in bash and lets you manage focus sessions and breaks through CLI

## Installation

You will need Bash 4+ and GNU command-line ultilities. You can use Linux, WSL or Git Bash on Windows.

Download the repo from github or clone it and open a terminal and run:

```bash
bash install.sh --local bin/focuscli
```

The installer puts FocusCLI in `~/.local/bin`. If the command is not found, run:
```bash
export PATH="$HOME/.local/bin:$PATH"
```

Check the installation:
```bash
focuscli --version
```

You can also run it direclty from the project folder without installing:
```bash 
bash bin/focuscli --help
```

## Usage

Open the interactice menu
```bash
focuscli
```
You can also use commands directly without opening the menu.

Start a focus session with the default duration of 25 minutes:

```bash
focuscli start
```
Start a custom session with a task label:
```bash
focuscli start 15 "Math homework"
```
Take a five minute break or run a focus seesion followed by break:
```bash
focuscli break 5
focuscli cycle 25 5
```

The default focus time is 25 minutes and the default break time is 5 minutes.
You can set either duration to any whole number from 1 to 180 minutes.

Press `Ctrl+C` to cancel a running timer. Only completed sessions are saved. If you cancel during the break of a cycle, the completedn focus session is still kept.

### Pomodoro Presets
FocusCLI have  four presets.
| Preset | Focus | Short break | Long Break |
| --- | --- | --- | --- |
| Classic | 25 min | 5 min | 15 min |
| Deep |50 min | 10 min | 20 min |
| Quick | 15 min | 3 min | 10 min |
| Custom | Configurable | Configurable | Configurable |

Start a single session using a preset:
```bash 
focuscli preset deep "Studying"
```
Run multiple Pomodoro sessions:
```bash
focuscli pomodoro classic "Homework"
```

### Uninstallation
To remove FocusCLI, run:
```bash
bash uninstall.sh
```
The session history and settings will not be deleted.

## Disclosure
I used AI for learning and assistance at some places for guidance, planning, doubt solving, and error debugging. I have mentioned about it in my `devlog.md`