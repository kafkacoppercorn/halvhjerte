# Halvhjerte

## Where we started

A young man has lived with half a heart for as long as he can remember. He sets out in his own boat to find whoever might have the other half. Most of his life is spent at sea, surrounded by the vast blue water and white ripples the director remembers from playing The Legend of Zelda: Phantom Hourglass as a child.

Once in a while he goes ashore hoping to find a kindred spirit, a brother, a sister, a parent, a boyfriend or a girlfriend. He always leaves a little changed, carrying more than he came with, and always disappointed that he hasn't found the other half of his heart. The ending is open. The game is about the journey.

## Where we are

The game opens looking over the stern of a little wooden boat on an endless blue sea. A lone dark-haired sailor in red sits between golden gunwales. The 21-unit hull bobs in the lower center of the screen. Its wooden sides and deck are drawn in two passes from 21 cross sections, each scaled by its distance from the camera. There is no land, interface or sound yet.

Hold Up to sail in the direction the bow points. The boat accelerates to one pixel per frame at 30 fps and coasts to rest on release. Left and Right steer even at rest. Turning builds to 90 degrees per second over about a quarter second and eases back to zero on release. Reversing the rudder takes time to overcome the existing turn. The camera turns with the boat. Foam drifts outward in world space and projects into two trails that curve as the boat turns.

The Mode 7-style view places the camera 54 units behind the boat and 36 above the sea, with a focal length of 90 pixels and the horizon at row 34. White clouds scroll with the heading above a pale strip of sky. At startup the game draws blue streaks and broken crests into a 128×128 texture and copies it into sprite memory. A repeating 16×16 tile map supplies one textured line per screen row from row 40 down. Each row samples the water at a distance inversely proportional to its height below the horizon. Three groups of crests cycle between blue, pale blue and white over 3.2 seconds.

## Where we went
