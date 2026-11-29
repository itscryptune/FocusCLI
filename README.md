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

## Disclosure
I used AI assistance at some places for guidance, doubt solving, and error debugging. I have mentioned about it in my `devlog.md`