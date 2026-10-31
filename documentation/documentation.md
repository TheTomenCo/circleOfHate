## Documenting

### Flowcharts
Use `Draw.io` to make a flowchart.
The syntax for a flowchart is as such:
- circle/rounded rectangle:
	start/end nodes
- rectangle:
	a process (i.e. print, write, function call, etc..)
- rectangle with bars on each side:
	I/O (input/output) node (e.g. Input.is_action_pressed())
- diamond:
	question/condition (e.g. if statements)
	arrows go to left (or just the side) for false/no, and down 
	for true/yes
	label yes/no on arrows
- irregular hexagon:
	[loops][]
- triangle:
	merge (branches)
- cylinder:
	database

### Writing documentation
when writing documentation, try to use as simple language as possible,
make it readable in multiple editors,
(some don't have text wrapping (e.g. Godot editor, KDE Kate))
go into as much detail as you can. The docs are a backup to in-line
or in script comments. Comments are still a huge part in understanding
code while the docs act as a backup and re-enforce your own understanding
of the code.


---


## features


#### weapon pickups
the weapon pickup system works off of 2 combined scenes. `[weapon]Pickup.tscn` and `[weapon].tscn`.
The pickup scene has a detection radius using `area2D` which sends a signal to the 
[global] (https://www.tomen.games/progects/documentation/godot_globals) script `[weapon]_pickup.gd`
changing the variable `[weapon]Pickup.[weapon]PickedUp` to true.
This is then read by the player/`movement.gd` script which changes the visible weapon accordingly.

##### pickup time passed
after picking up a weapon, a global variable on the GlobalVariable board,
`recentPickup`, is changed to true. This is to furfil the `if: time elapsed`
condition for the system.

``` GDscript
if GlobalBoard.recentPickUp == true:
	if GlobalBoard.i < 400:
		GlobalBoard.i += 1
	if GlobalBoard.i >= 400:
		GlobalBoard.i = 0
		GlobalBoard.recentPickUp = false
```

---

#### animation turning
The player sprite turns based on the directional key being pressed at the current time.
To do this, it reads the 2D Vector output of `direction`:

`var direction := Input.get_vector("left", "right", "forward", "backward")`

then, using a switch case in the `movement.gd` script, it selects one of four animation sets.
(left, right, forward, backwards) / (leftWalk, rightWWalk, backWalk, default)

The animation sets were added via an animatedSprite2D node.
Each one is labelled as a new animation imported from an animation sheet with
the settings: 1 vertical, 4 horizontal, frames: (0 - 3).

---
