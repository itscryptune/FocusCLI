# FocusCLI
## Devlog 

**Each Quotes below represent the work for one commit.**

> Set up the workspace. initialized git and created gitignore and gitattribute files. 

> I created some project folders and added the first bash entry point under `bin/`. I started with small help function, then added the command dispatcher and the source guard so tests can load the function without automatically running the CLI
> I generally use linux but using windows this time for this project so setup some competibility settings other things. 
> This gives the project a basic structure i can build on. 

> Started with a countdown that subtracts one second after each sleep, then switched to a deadline to avoid accumulating delays. Redirected output now only prints the final time. 

>I added start and break commands with 25 minute for start and 5 minutes for break as defaults. I limited the durations to whole minutes from 1 to 180. Added Ctrl+C handling.
> Make some check format files in `.scratch` folder (in .gitignore currenly as i am using it for local checks only)

>I added local TSV history using the XDG data directory. The timer saves a row only after completion and reports a failed write separately. done some test for storage checks.
>Done some silly mistakes and not able to find it, asked ai to debug. Just forgot `$`. 

> I added a history table and separate focus and break totals, made the history and stats commands working and tested them.
> I found i am making a mistake of improper space and when self debugging unable to find what i missed, used ai to debug here and found only 1 space was missing and rest was correct. 

> I added a single focus and break cycle. Both durations are checked before stsrting and a finished focus is kept if the break fails.
>Updated help, extra argument handling. 
>Decided to try adding a verison command. 

>I moved the timer, validation and history check into a regression script. Used temporary directories and timer stubs for the longer cases. 
>I tried shellcheck for finding bugs or the missing spaces or wrong quotes direcly instead of debugging using ai again and again if i miss it. 

 >I built a local installer for `~/.local/bin`. Directly copying could overwrite an existing file, so i changed it to stage and syntax-check the script firt and refuse conflicting installs. 

 >I added the remote download mode using a fixed release tag. I also added the installer tests for paths with spaces, repeated installs, conficting files and invalid scripts. The remote download needs a published release tag. 

 > I created the `README.md`.

 >I am preparing the first release v0.1.0 on Github.

 >I added a small key input probe and changed the timer to track active seconds. I also added pause, resume, reset and stop keys. The new history writer is in place but the session function still needs to use it. 

 >I connected the timer state to an 8 field history record and removed the old writer. Stopped attempts now have their own status. I updated the history view, totals and timer stubs for the new fields. Got some issue, use ai to understand them and debug.

 >I added a progress bar and moved display code into a separate function. The control checks cover pausing, resuming, resetting, and stopping. 

 >I Added a persistent preferences for durations, session count, daily goal, theme, sound and auto-next. I parsed the settings as data rather than bash code, and saved through a temporary file. The CLI defaults now use them. <br><br>
 >I just noticed i got some issue with the lapse i was using to record my session gotta fix it soon. 

 >I added classic, deep, quick and custom presets for the pomodoro timer styles. I also add terminal colors and a completion bell. The new Pomodoro command supports several focus sessions, a final long break and optional prompts between sessions. 

 >I added an interactive menu for the main commands and settings. Reused the existing functions instead of adding separate time logic. Found out that the interactive menu stucks in an endless loop. Fixed it. 

 > I added exact task and date filters, plus a 7 day focus report with daily bars, top task, goalprogress and streak. Reports use the UTC finish date so the grouping is consitent. Used Ai for some debugging and troubleshooting and some ideas.

 > I updated the help text and changed tbe empty history messages for more clarity as stopped sessions are saved now. 

 > I added feature tests for settings , preset vaules, stopped sessions and reports. Used synthetic records and timer stubs to check the four session sequence, final long break and skipped breaks.

 > I wanted to split the larger script `bin/focuscli' into smaller files for better code organisation but dropped this idea. <br>
 > I added an uninstaller that checks the installed executable before removing it and leaves history and settings alone. I also added a removal test to check if working properly.

 > I identified some issues and some previous issues i was skipping to work later. Now i am trying to fix them. Used AI to rewrote my `settings_menu`, `history_menu`and `preset_menu` based on the original functions for better and cleaner terminal view.

>I changed the timer redraw so the complete frame is printed together. Added the task, full key hints and a saved session summary, and made reset resume the countdown. rewrote `render_timer` function.

> I updated the `README.md`

 >I am preparing the new release v1.0.0 on Github.

 > I decided to commit the `.scratch/` folder and files i used for small experiments and other during development and kept it out of git till now. commiting them to github for reference.  