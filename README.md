<img width="959" height="539" alt="image" src="https://github.com/user-attachments/assets/33c3a1e8-4839-4bc9-9ecf-760d37fad153" />MazeRush Update

Why I made it- It was initially made for HackClub pixl but I continued developing the project for Phantom because I taught it was cool.

Current features: I added the level menu screen and Updated the button layout and change some code for the button's navigation from scene to scene togehter with updating old levels of the game to look more neat.

Tools used- Godot and GDScript

Development- It's safe to say that the development progress for the recent update was all sunshine and rainbow, what actually took time the most was tweaking the game's code and look to make gameplay experience better.

Installation : It will be a browser game for now, I will be realizing it on my itch page: https://vick-88.itch.io/, you can install the Godot Engine version 4 , open the folder there and run the game.

Images

<img width="959" height="539" alt="updated button layout" src="https://github.com/user-attachments/assets/b8227da6-2c65-433b-82c8-7bdd143ded85" />

<img width="959" height="539" alt="levelscreen" src="https://github.com/user-attachments/assets/18bbbeb2-dee8-44bc-8af3-1bdfd058f20a" />

<img width="959" height="539" alt="levelscreen2" src="https://github.com/user-attachments/assets/b621f5b6-ad56-4d32-b17d-35d1301280f7" />


Latest Update — December 18, 2026

Today I was  majorly focused on expanding MazeRush's gameplay mechanics and improving its combat system.

Development Progress
- Worked on implementing a boss fight for Level 5.
- wxperimented with boss attack patterns and multi-directional bullet spawning.
- Worked on spawning multiple projectiles and controlling their movement and direction(this was actually what took my time).
- Debugged issues with projectile behavior, including bullets moving incorrectly and escaping through walls.
- Continued improving enemy interactions and gameplay functionality.
- Experimented with new attack mechanics to make boss fights more challenging and engaging.
- Added boss to main game scene.

The part of the development that really took my time was the part where I had to make the enemies spawn correctly
from the boss, I tried spawning of of the enemies all at once but they woul lag and theu won't track down the player properly caus ethey will be stock together, this left me seriously brainstorming on a better way to go around the spawing,but I didn't comeuo with any thing useful, it was then I made my research and found out about something they call "Tau" which is basically a full circle in radians (2*Pi), so from here I found out that I could use the for loop to instantiate these enemies at any part of the circumference.
They are actaully alot of other things that where challanging for me to figure outbecuase this time the code logic just felt like becoming more complex and sometimes it's very overwhelming for me as a rookie.

Notice: I reduced the levels to 5 levels becuase initially they where 15 and I thought it would be to long to play.


Images

<img width="959" height="539" alt="level5" src="https://github.com/user-attachments/assets/add8eb74-ec4a-4f58-8ce7-d62de5ab884c" />

<img width="959" height="539" alt="level5script" src="https://github.com/user-attachments/assets/ae7eadde-865c-4665-9248-ad4177ca9ad0" />













