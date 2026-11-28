# Survival-Game-Mips
"Title" is a top-down survival game heavily inspired by the 2014 indie horror game Five Nights at Freddy's. The game is made entirely in MIPS assembly language

# Download
To play the game, MARS (MIPS Assembler and Runtime Simulator) is required. It can be downloaded from the tools folder of this repository.
You must also have Java installed on your machine to run MARS.
The game itself can be downloaded as a zip folder from the releases tab.

# Running
- In MARS, go to the settings tab
- Check "Assemble all files in directory"
<img width="279" height="182" alt="Screenshot 2026-11-28 005346" src="https://github.com/user-attachments/assets/2328ab02-9317-4e6a-9c58-d27e4293d071" />
<br>
<br>

- Use the Bitmap Display and MMIO Simulator tools in MARS
- Connect both tools to MIPS before running
- Run the game from main.asm
<img width="254" height="213" alt="image" src="https://github.com/user-attachments/assets/8a044c90-5384-4794-a85a-3f9f21ca399e" />
<br>
<br>

Bitmap Display settings
- Unit Width in Pixels: 4
- Unit Height in Pixels: 4
- Display Width in Pixels: 512
- Display Height in Pixels: 512

# How to play
- Controls: A to open/close left door, D to open/close right door
- Objective: Survive the night by keeping the animatronics from entering the security room
- You lose if you run out of power or fail to prevent an animatronic attack
- The current power level and time are shown in Run I/O
