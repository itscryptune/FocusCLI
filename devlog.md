# FocusCLI
## Devlog 

**Each Quotes below represent the work for one commit.**

> Set up the workspace. initialized git and created gitignore and gitattribute files. 

> I created some project folders and added the first bash entry point under `bin/`. I started with small help function, then added the command dispatcher and the source guard so tests can load the function without automatically running the CLI
> I generally use linux but using windows this time for this project so setup some competibility settings other things. 
> This gives the project a basic structure i can build on. 

> Started with a countdown that subtracts one second after each sleep, then switched to a deadline to avoid accumulating delays. Redirected output now only prints the final time. 