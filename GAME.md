# Halvhjerte

## Where we started

A young man has lived with half a heart for as long as he can remember. He sets out in his own boat to find whoever might have the other half. Most of his life is spent at sea, surrounded by the vast blue water and white ripples the director remembers from playing The Legend of Zelda: Phantom Hourglass as a child.

Once in a while he goes ashore hoping to find a kindred spirit, a brother, a sister, a parent, a boyfriend or a girlfriend. He always leaves a little changed, carrying more than he came with, and always disappointed that he hasn't found the other half of his heart. The ending is open. The game is about the journey.

## Where we are

The long crossings and activities with no finish line explore loneliness, impatience and boredom. The player decides when they have played enough fetch, spent enough time with the ghost, caught enough fish or planted enough flowers to sail again.

### Boat and sailor

The game opens close behind a small wooden sailboat. A young man sits just right of centre, always seen from behind. His 24-pixel seated figure has tousled dark hair, a shaded red shirt with rolled cuffs and dark trousers. His left hand moves the tiller and his right braces against the rail. Offset the hand-drawn rows progressively from seat to shoulders and head so he leans into turns as the boat rolls. Keep the simpler overhead figure ashore. A curved white mainsail opens to port, a smaller jib to starboard, and a red pennant flutters to screen left on both the sailing and moored boat. Draw the hull from 23 cross sections, with a white stripe, gold rails, a coil of rope and a dark broken reflection. Draw the sails in horizontal strips with shaded folds and curved seams. They fill with speed. The hull bobs every 64 frames and heels with the rudder and a gentler 96-frame roll. The only sound is the dog barking ashore.

### Sailing controls, steering and debug mode

Hold Up to sail in the direction the bow points. The boat accelerates to one pixel per frame at 30 fps and coasts to rest on release. Debug mode starts off each run. Press Enter or P and select Debug Mode with X to toggle it. The pause menu stays open and shows the new setting. With debug mode on, hold X at sea to multiply travel by ten while sailing or coasting. Release X to resume normal speed. Remove the debug toggle and boost before release. Left and Right steer even at rest. Turning builds to 90 degrees per second over about a quarter second and eases back to zero on release. Reversing the rudder takes time to overcome the existing turn. The camera turns with the boat. Foam drifts outward in world space and projects into two trails that curve as the boat turns.

### Compass and island markers

A brass-edged horizontal compass sits at the top centre. Eight bearings spaced 20 pixels apart scroll along a ticked line beneath a fixed red pointer. North is red. At sea the scale follows the bow even when turning in place. The compass disappears on landing and returns when the sailor boards the boat. A white question mark below the scale points to each new island as soon as it appears on the horizon. It stays even if the sailor turns away or sails out of sight. The first landing replaces it with the island’s own icon for the rest of the run. A dog face points back to the first island, a white ghost to the second, a fishing rod with a red and white float to the third, a temporary flower to the fourth and a single peak to the fifth. All five follow the shortest bearing across the wrapping sea. A marker beyond the scale stays at the nearer end with an arrow showing which way to turn. Stack markers less than 12 pixels apart in rows 10 pixels high, keeping each aligned to its bearing.

### Camera, clouds, sea and daylight

The Mode 7-style camera sits 44 units astern and 25 above water, with a 96-pixel focal length and the horizon at row 44. Large puffy clouds scroll across the dithered blue sky as the boat turns. Space 24 low clouds at fixed bearings around the horizon. Project their directions with the same 96-pixel focal length as the islands. Turning left carries them right across the screen. Sailing straight leaves them at the same bearings. The first 128 sprite slots hold a fixed 128×64 ocean texture captured from the original generator with seed 55. Broken loops of pale blue crests and short streaks lie over deep blue. A repeating 16×8 tile map supplies a textured line for each row from 48 down. Sample depth is 2400 divided by the row’s distance below the horizon. Offset each row with a gentle swell, cycle three groups of crests toward white and add glints and splashing foam. The first row of the shared graphics and map region holds the garden sprites at slots 128–143. A 32×28 speech bubble occupies a 32×32 sprite block starting at slot 148. Flip it horizontally for the figure on the right.

The whole journey takes place in daylight. Use a fixed display palette at sea and switch to pale yellow sand and pink petals ashore.

### World coordinates and sea wrapping

The sea wraps every 4,194,304 sailing units on each axis, about 39 hours of straight sailing at normal full speed. Store boat and island coordinates at 64 sailing units per map unit so PICO-8’s fixed-point arithmetic wraps them naturally. Read compass bearings from the full relative coordinates. Clamp each axis to 16 map units before converting to local sailing units for projection and landing. Repeat the water texture every two map units.

### Island discovery and placement

Begin on open water with no island marker. Silently accumulate the distance sailed each frame. After 100 units, reveal the dog’s island ahead using the same horizon rise as the later islands. Turns and coasting count, but walking, turning in place and pushing off do not. Revisiting the dog preserves progress. After leaving the dog’s island, sail 1,500 units (about 50 seconds at full speed or 5 seconds at full boost) to reveal the second island. After the first landing on the second island, sail another 2,000 units (about 67 seconds or 6.7 at full boost) to reveal the third. After leaving the third island, sail 2,500 units (about 83 seconds or 8.3 at full boost) to reveal the fourth. After leaving the fourth island, sail 3,000 units (100 seconds at full speed or 10 at full boost) to reveal the fifth and final island. Each crossing counts only distance sailed after visiting the preceding island. Revisits preserve progress. Place each new island 530 units ahead, considering bearings 0.07 and 0.035 turns to either side if a previous island blocks the course. Keep all positions fixed for the rest of the run and draw the islands from farthest to nearest.

### Coastlines, cliffs and island layouts

When each of the first four islands appears, turn its pine side toward the boat with the peaks behind it. Fix that orientation in the world so the sailor can circle behind the island. On return trips the first island keeps its full height at a distance. On the first island, project eight rocky outcrops and two pines in depth order. Scale the 13×16 pine starting at sprite 220 with distance and anchor its trunk to the grass. Two steep peaks dominate the skyline. Each outcrop has an irregular octagonal base, a narrower offset rim and a grassy crown. Fill the visible triangles in horizontal bands with sunlit and shaded facets, trailing greenery and dark footings. Intersect the sea rows with concentric rings of shallows, moving white surf, sand and grass.

Reveal the second island’s single high peak over the horizon before its lower rocks and pine as the boat closes the first 100 units. The third island has two tall peaks and a pine. The fourth island has a tall peak flanked by two lower ones and a pine on the near right shore as seen at discovery. The fifth has one bare peak. All five share the first island’s large coastline ashore. The dog and fetch stay on the first island.

### Landing, walking and boarding

Within 48 units of any island centre, stop and switch to a scrolling north-up view inspired by the sparse overhead landscapes of Liquiddream’s Low Mem Sky. At the centre, just five pixels suggest the sailor, with a red shirt and a single dark pixel that shifts as he walks. Always land at the centre of the southern beach facing north, regardless of the approach. Place the sailor nine pixels inland and the boat six pixels offshore. Wait for the sailing input to change before walking so a held direction cannot take him straight back aboard. Explore by landmarks alone.

Use the arrows to walk in eight directions at one pixel per frame. The sea, lake and pine woods block the sailor. River water, mud, flowers and wheat leave a short broken trail like the pink-water wake in Low Mem Sky. The dog leaves the same trail on those surfaces and a matching wake when swimming in the lake. Emit two tiny flecks per moving frame at the previous foot position, one pale and one coloured for the surface. They drift apart and disappear independently after 10–23 frames. Sand and grass leave no trail.

Walk south into the water within five pixels either side of the moored boat to return to the sea view. The boat starts at rest facing outward, 53 units from the island centre so even a boosted arrival leaves five units of clearance on departure. Leave the ghost island from its east side facing east and the lake island from its south side facing south. At the first, fourth and fifth islands, depart on the side where the boat arrived.

### Terrain and landmarks

Each island spans 609 pixels east to west and roughly 464 north to south in the overhead view. Keep the sailing view and landing radius unchanged. Build each island as vertical strips with a stack of coloured spans in each. Draw back to front and read the topmost span underfoot for movement and trails. Shape the elliptical coast with overlapping sine waves. Edge the yellow sand with white surf and light blue shallows. Scatter tufts and rocks across green grass. Layer irregular elliptical patches clipped to the grass. Anchor the details to a staggered six-pixel grid with uneven spacing. Sprites 208–217 preserve the original pine, two flowers, wheat, three puddles, two grass tufts and sand fleck. Use three entries per terrain colour to keep the same variation at each grid point. Draw water glints separately so they still shimmer. The rock uses sprite 218. The moored boat uses a 16×16 block starting at 222. Bob the boat one pixel over 96 frames and draw its fluttering pennant separately.

On the first island, walk inland from the southern beach through pink and white flowers on lime green. Golden wheat lies to the west. More fields cover the western and northern slopes. Dense groups of dark, pointed pines stand in the northwest, southwest, centre and east. A deep blue lake west of centre feeds a winding light blue river to the east coast. Brown mud with scattered dark puddles borders the lake outlet and both banks downstream. Short glints shimmer on the water. The sailor can wade across anywhere along the river. The cliffs are scenery in the sailing view only.

On the second island, flower meadows lead around both sides of a pine grove blocking the direct route north from the beach. The ghost waits in a grassy clearing between the woods. More flowers lie beyond the northern trees.

On the third island, wheat fields flank a stretch of mud and puddles leading to the central fishing lake. Keep the lake 108 pixels wide and 72 high with all banks accessible. Pines line the northern slopes and eastern shore.

On the fourth island, broad wheat fields surround three small impassable ponds running diagonally from northwest to southeast. Break up the fields with flowers and two small pine groves. The middle pond and surrounding flowers sit just south of the central garden.

The fifth island is empty beyond the beach and grass. The sailor can walk around and board again. There is no encounter or ending yet.

### First island — Fetch and barking

The sailor lands without a speech bubble. On the first frame the dog runs toward him on each visit, a wide bubble above the sailor shows a red half-heart with a peach glint. Round the corners, outline them in black and line the pale yellow interior with orange. A white glint follows the upper curve. It stays visible even if he steps back. When the dog first sets down the ball, a bubble above him shows the mirrored half. Each red half has two pixels of clearance above and below. It is 15 pixels tall with a round jigsaw tab projecting from its straight edge. The tabs face each other and would collide if the halves came together. Taking the ball starts a half-second fade on both bubbles. A 4×4 dither pattern makes one more pixel per block transparent each frame for 15 frames. The bubbles stay gone for the rest of the visit.

A brown dog measuring seven pixels from tail to nose and five pixels tall at rest waits facing west with the ball on the northeast beach, 200 pixels east of centre and 11 pixels south of the waterline. He stays put in view until the sailor is within 42 pixels on both axes, then runs to him and sets down the ball. Use sprite 147 for the ball throughout fetch, a four-pixel-wide red circle with the highlight inside its rim. His tail wags and his body bobs by one pixel as he runs. Sprites 224–229 face right and 230–235 face left to preserve the original paw positions. Each direction has two tail poses and a raised stride for land, then the same sequence for swimming. Alternate every four frames and draw the black nose separately. Walk up to take it or hold X within seven pixels. While holding X, aim in eight directions with the arrows without moving. Release to throw. The sailor raises the ball for up to 36 frames (1.2 seconds). Longer holds increase both height and range, from about 19 to 76 pixels at 3.15 pixels per frame. A full throw can travel beyond the screen. Draw the ball above a moving ground shadow on a parabolic arc.

Check the ball’s path against the ground four times per frame. A hit on the pine woods reverses the throw at half speed with at least six frames of flight left. A second hit stops it. If the ball lands at sea, it bobs on a white ripple and washes toward the last point ashore, pulsing between 0.12 and 0.76 pixels per frame over 48 frames. The dog waits for it at the waterline.

The dog barks once on each approach with the ball, including their first meeting. Trigger the sound up to 15 frames (half a second) before the expected drop, based on the remaining distance to a stationary sailor. The bark follows the director’s recorded “wuf” over about 0.18 seconds. Two triangle waves build from a low onset to a brief rounded peak and fade into a soft noisy ending (SFX 0 and 1). He chases the ball as soon as it is thrown, skirts pine woods and the sea, swims through inland water and brings it back, even if the sailor moves away. He also retrieves a dropped ball left behind. There is no score or end to fetch. The sailor can always leave by returning to the boat.

### Second island — The ghost

On each visit to the second island, a ghost stands still on the grass 18 pixels east and 12 north of the island centre. Give it the sailor’s five-pixel silhouette in white with a pale grey foot. When the sailor comes within 25 pixels, the ghost silently glides toward him at up to 1.15 pixels per frame, stopping 10 pixels away. If he steps closer, the ghost stays still and fades one pixel at a time, losing its foot first and its head last. It is invisible below six pixels. Reverse the fade as he moves away, restoring the full figure at 10 pixels. It keeps following until he leaves, even if he moves beyond the original radius. Both mismatched half-heart bubbles appear together as the ghost first glides toward the sailor. Keep them apart even when the two figures line up vertically. When the ghost loses its last pixel, both bubbles begin the same 15-frame fade as on the first island and stay gone for the rest of the visit. The ghost still reappears as the sailor backs away.

### Third island — Fishing

A fisherman in a blue coat and straw hat stands on the south bank at (16,37), his float already 30 pixels out on the lake. On each visit, coming within 24 pixels on both axes brings up both mismatched half-hearts. Leave the line visible between them. Keep the float still for two seconds, then shake the float and line for one second. The fisherman raises his rod and pulls a wriggling silver fish to the bank over the next second. Both bubbles fade over half a second and stay gone. He holds the catch briefly and casts again. Each new cast gets its own random 15–30 second wait before the next bite. He reels in every fish and keeps casting for the rest of the visit. The sailor can walk away or fish alongside him, with both lines getting bites independently.

Fish from any bank of the third island’s lake. When a point eight pixels toward the lake centre is water, hold X to draw the rod back. Release to cast a red and white float toward the centre. The cast grows from 14 to 38 pixels over one second. The sailor stands still until the line comes back. After a random wait of 15 to 30 seconds, the float shakes and the line trembles for one second. Press X again during the tremble to reel in a small wriggling silver fish. An early press reels in an empty line. If the bite passes, the fish escapes and the line winds in automatically. Cast again as often as desired. There is no score or inventory.

### Fourth island — Planting flowers

At the island centre, lay out four columns and three rows of brown soil squares with narrow grass seams. Space the hollows ten pixels apart. Show no target outline. Tap X to plant in the 9×9 brown square under the sailor’s visible foot, including its one-pixel shift as he walks. Grass seams do not count. Hold X while walking to sow at ten-frame intervals. Each seed grows into a white, pink, peach or red flower. Use sprite 128 for empty soil, 129–135 for the first 70 frames of growth, 136–138 for swaying flowers and 139–143 for the last three seconds of wilting. Each plot clears after 23 seconds, even if the sailor leaves.

Planting the first seed brings up the sailor’s half-heart. If all twelve seeds are in before any flower starts wilting at 20 seconds, show a second half-heart with its tail pointing to the middle of the bed’s top edge. Keep the bubbles through the three-second wilt. When the first flower is completely gone at 23 seconds, fade the visible bubbles over 15 frames using the same dither as on the other islands. The bed can be filled again.

### PICO-8 data storage

Keep repeated data in strings to conserve PICO-8 code tokens. Split hull widths and cliff shades into numbers. Use comma-separated rows for peaks, pines, terrain patches, the five ghost pixels in fade order and the fisherman’s horizontal strokes. A three-value row in an island silhouette gives pine position and scale. Five values give peak position, radius, height and lean. Sort islands and their scenery with the same back-to-front insertion routine. Store the question mark and five 11×9 island icons in 16×16 blocks starting at sprites 184, 152, 154, 156, 158 and 160. Remap colour 5 to black while drawing them so colour 0 stays transparent. Split the sailor artwork by line with number conversion disabled so each digit stays in its pixel column. Dots mark transparent pixels.

## Where we went

We moved closer to the sailor at the helm, then shrank him to five pixels ashore and took away the mini-map. On the first island, a dog brings him a red ball and barks with the director’s own “wuf.” The dog will play fetch forever. Only the player decides when it’s time to sail on.
