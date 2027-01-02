Purpose:
I made this pong clone in Godot to familiarize myself with the game engine and GDScript language.

Basic Information:
There's a player paddle, controlled by the "up" and "down" arrow keys, and an enemy paddle, which chases the ball. When the ball is struck by either paddle, its speed increases by 5%. A side scores a point when the opposite side's paddle fails to strike the ball, and it reaches that end of the board. Once a point is scored, the ball's position resets and its new initial speed depends on the combined score of both sides at that moment. The speed of the paddles is also set to increase with the combined score of both sides. As you can see, the game gets progressively more difficult. For a side to win, that side must have at least 10 points and lead by at least 2 points.

Other Information:
A paddle will be reset to its original position if it graphically clips with the ball. Prior to this implementation, an issue existed where the ball would clip with the paddle and horizontal borders. This prevented the ball from moving and reaching the edge of the board. ESC quits the game, R resets the game to its initial state (reset score, positions, etc.).
