# Halvhjerte

## Where we started

A young man has lived with half a heart for as long as he can remember. He sets out in his own boat to find whoever might have the other half. Most of his life is spent at sea, surrounded by the vast blue water and white ripples the director remembers from playing The Legend of Zelda: Phantom Hourglass as a child.

Once in a while he goes ashore hoping to find a kindred spirit, a brother, a sister, a parent, a boyfriend or a girlfriend. He always leaves a little changed, carrying more than he came with, and always disappointed that he hasn't found the other half of his heart. The ending is open. The game is about the journey.

## Where we are

The game opens close behind a small wooden sailboat. A young man sits just right of centre, always seen from behind. His 24-pixel seated figure has tousled dark hair, a shaded red shirt with rolled cuffs and dark trousers. His left hand moves the tiller and his right braces against the rail. Offset the hand-drawn rows progressively from seat to shoulders and head so he leans into turns as the boat rolls. Keep the simpler overhead figure ashore. A curved white mainsail opens to port, a smaller jib to starboard, and a red pennant streams west in a steady east wind. It flutters from mast to tip and foreshortens as the camera turns into or away from the wind. It also flies west on the moored boat. Wind affects only the pennant. Draw the hull from 23 cross sections, with a white stripe, gold rails, a coil of rope and a dark broken reflection. Draw the sails in horizontal strips with shaded folds and curved seams. They fill with speed. The hull bobs every 64 frames and heels with the rudder and a gentler 96-frame roll. The only sound is the dog barking ashore.

A small wooden compass with a brass rim and parchment dial sits in the upper right. Its red needle points north relative to the camera. A plaque below shows the closest of eight compass headings. At sea it follows the bow even when turning in place. Ashore the view stays north-up and the plaque shows the last direction walked, starting north on landing.

Hold Up to sail in the direction the bow points. The boat accelerates to one pixel per frame at 30 fps and coasts to rest on release. Left and Right steer even at rest. Turning builds to 90 degrees per second over about a quarter second and eases back to zero on release. Reversing the rudder takes time to overcome the existing turn. The camera turns with the boat. Foam drifts outward in world space and projects into two trails that curve as the boat turns.

The Mode 7-style camera sits 44 units astern and 25 above water, with a 96-pixel focal length and the horizon at row 44. A dithered blue sky, puffy clouds and a low cloud bank rotate with the heading. At startup draw broken loops of pale blue crests and short streaks over deep blue, then copy the 128×64 texture into the first 128 sprite slots. A repeating 16×8 tile map supplies a textured line for each row from 48 down. Sample depth is 2400 divided by the row’s distance below the horizon. Offset each row with a gentle swell, cycle three groups of crests toward white and add glints and splashing foam. The shared graphics and map region stays free.

The sea wraps every 1,152 units on each axis. The first island lies 160 units north of the boat. Project eight rocky outcrops and two palms in depth order. Two steep peaks dominate the skyline. Each outcrop has an irregular octagonal base, a narrower offset rim and a grassy crown. Fill the visible triangles in horizontal bands with sunlit and shaded facets, trailing greenery and dark footings. Intersect the sea rows with concentric rings of shallows, moving white surf, sand and grass.

Within 48 units of the centre, stop and switch to a scrolling north-up view inspired by the sparse overhead landscapes of Liquiddream’s Low Mem Sky. At the centre, just five pixels suggest the sailor, with a red shirt and a single dark pixel that shifts as he walks. He starts on the southern beach near the moored sailboat. Explore by compass and landmarks alone.

Build a 305-pixel-wide island from vertical strips shared by drawing and collision. Vary an elliptical coastline with overlapping sine waves. Edge the yellow sand with white surf and light blue shallows. Dot the green interior with tiny tufts, palms and rocks. Short white glints shimmer on the water. A lake feeds a winding eastbound river. Walk around the lake or cross the river on the narrow plank bridge east of centre. The cliffs are scenery in the sailing view only.

Use the arrows to walk in eight directions at one pixel per frame. Water blocks movement. Walk down to the moored boat to return to the sea view. The boat starts at rest just off the coast facing away from the island, regardless of the approach angle.

A brown dog measuring seven pixels from tail to nose and five pixels tall at rest runs to the sailor on landing and sets down a red ball. His tail wags and his body bobs by one pixel as he runs. Walk up to take it or hold X within seven pixels. While holding X, aim in eight directions with the arrows without moving. Release to throw. The sailor raises the ball for up to 36 frames (1.2 seconds). Longer holds increase both height and range, from about 19 to 76 pixels at 3.15 pixels per frame. A full throw can travel beyond the screen. Draw the ball above a moving ground shadow on a parabolic arc.

The dog barks once on each approach with the ball, including their first meeting. Trigger the sound up to 15 frames (half a second) before the expected drop, based on the remaining distance to a stationary sailor. The bark follows the director’s recorded “wuf” over about 0.18 seconds. Two triangle waves build from a low onset to a brief rounded peak and fade into a soft noisy ending (SFX 0 and 1). He chases the ball as soon as it is thrown, swims if needed and brings it back, even if the sailor moves away. He also retrieves a dropped ball left behind. There is no score or end to fetch. The sailor can always leave by returning to the boat.

## Where we went

We moved closer to the sailor at the helm, then shrank him to five pixels ashore and took away the mini-map. On the first island, a dog brings him a red ball and barks with the director’s own “wuf.” The dog will play fetch forever. Only the player decides when it’s time to sail on.
