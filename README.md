# Night Shift (FNAF in MIPS)
Night Shift is a top-down survival game heavily inspired by the 2014 indie horror game Five Nights at Freddy's, made entirely in MIPS assembly language.
<br>

<p align="center">
  <img width="940" height="601" alt="Screenshot from 2026-11-30 01-01-26" src="https://github.com/user-attachments/assets/965981ac-0505-4192-85ad-05d409919e6f" />
</p>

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
- Assemble and run the game from main.asm
<img width="254" height="213" alt="image" src="https://github.com/user-attachments/assets/8a044c90-5384-4794-a85a-3f9f21ca399e" />
<br>
<br>

Bitmap Display settings
- Unit Width in Pixels: 4
- Unit Height in Pixels: 4
- Display Width in Pixels: 512
- Display Height in Pixels: 512
- Base address for display: 0x100100000 (static data)

<br>

<div align="center">
  
| Door block | Foxy's movement |
| :-----: | :-----: |
| <img width="350" height="350" alt="defend" src="https://github.com/user-attachments/assets/50ad777d-d27a-48b4-9752-caf2f50aa5b9" /> | <img width="350" height="350" alt="foxy_move" src="https://github.com/user-attachments/assets/41aeaefe-398f-4820-91f9-bb1882a14e4f" />|
  
</div>

<br>

# How to play
- Controls: A to open/close left door, D to open/close right door
- Objective: Survive the night by keeping the animatronics from entering the security room
- You lose if you run out of power or fail to prevent an animatronic attack
- The current power level and time are shown in Run I/O
- To quit the game, press Q

<br>

User input is taken from text typed in the Keyboard and Display MMIO simulator text box.

<br>

<p align="center">
  <img width="780" height="532" alt="image" src="https://github.com/user-attachments/assets/24c21edb-6221-4e2c-a563-43c6682d2742" />
</p>

<br>

<p align="center">
  Death Screen
</p>

<br>

<p align="center">
  <img width="931" height="564" alt="death" src="https://github.com/user-attachments/assets/66de9b39-5896-49c6-a026-8b9697d32848" />
</p>
