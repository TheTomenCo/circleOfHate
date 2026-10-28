## features


#### weapon pickups
the weapon pickup system works off of 2 combined scenes. `[weapon]Pickup.tscn` and `[weapon].tscn`.
The pickup scene has a detection radius using `area2D` which sends a signal to the 
[global] (https://www.tomen.games/progects/documentation/godot_globals) script `[weapon]_pickup.gd`
changing the variable `[weapon]Pickup.[weapon]PickedUp` to true.
This is then read by the player/`movement.gd` script which changes the visible weapon accordingly.

#### animation turning
The player sprite turns based on the directional key being pressed at the current time.
To do this, it reads the 2D Vector output of `direction`:

`var direction := Input.get_vector("left", "right", "forward", "backward")`

then, using a switch case in the `movement.gd` script, it selects one of four animation sets.
(left, right, forward, backwards) / (leftWalk, rightWWalk, backWalk, default)

The animation sets were added via an animatedSprite2D node.
Each one is labelled as a new animation imported from an animation sheet with
the settings: 1 vertical, 4 horizontal, frames: (0 - 3).
