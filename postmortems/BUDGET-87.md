# Halvhjerte · Prototype 87 budget

**403 tokens free today.** Restoring the ocean start frees 46 more. Removing debug mode at release frees another 36. That gives the intro and audio **485 tokens** before touching a single encounter or visual detail.

I would keep every encounter while prototyping the intro. The half-heart only fits in the clearing. Each earlier meeting gives the player a different way to discover that it doesn't fit yet. The ending itself costs less code than the boat's wake.

## What changed

The same 13×24 seated boy now lives in six previously blank sprite slots. He still leans one row at a time. The walking boy reuses the two poses from the ending. The compass, boat fittings, arms, fish, fisherman and ghost share a small drawing routine. Each shape stores its strokes in a string. Two movable endpoints keep the boy's hand on the tiller. The cliff renderer uses named coordinates, and both clearing and shoreline views use the same camera setup.

| Resource | Prototype 86 | Prototype 87 | Remaining |
|---|---:|---:|---:|
| Code tokens | 8,192 | 7,789 | 403 |
| Compressed code bytes | 14,665 | 14,541 | 1,075 |
| Source characters | 37,038 | 36,496 | 29,039 |
| Sprite slots with pixels, estimated | 228 | 234 | 22 blank |
| SFX slots | 2 | 2 | 62 |
| Music patterns | 0 | 0 | 64 |

**Audio has its own storage.** PICO-8 stores notes and patterns separately from code. The instruments and sound effects share the 64 SFX slots. A simple `music(0)` or `sfx(2)` call costs three tokens. Timing, fades, transitions and playback rules cost extra. There are four simultaneous channels. The bark starts two sounds together, so leave two channels available at that moment if the music should continue uninterrupted.

**Artwork has tighter limits.** Blank slots are scattered and include sprite 248, which must stay blank for the ending. Map rows 8–23 contain the ending bubbles and rows 24–31 contain the walking tracks. Zero bytes inside those rows are part of the artwork and movement. Map rows 0–7 use columns 0–15 for water, leaving 896 bytes to the right in eight strips. The lower sprite bank shares memory with map rows 32–63.

## Where all 7,789 tokens go

Each source file counts once. Positive savings include work moved into shared code. Growth in those shared routines is included in the total.

| System and source | Before | Now | Saved | Current breakdown in tokens |
|---|---:|---:|---:|---|
| [Islands at sea](../src/land.lua) | 1,467 | 1,428 | 39 | Cliff faces and crowns 359, visibility and projection of each island 289, silhouettes and rock construction 213, discovery and placement 185, triangle fills 144, beach rings 124, world projection 60, depth sorting 29, wrapped offsets 25 |
| [Boat](../src/boat.lua) | 1,205 | 1,107 | 98 | Wake movement and drawing 268, hull and stern 233, sail cloth 183, reflection and splashes plus draw order 163, rigging 107, steering and travel 81, pennant 47, setup 25 |
| [Terrain and trails](../src/terrain.lua) | 976 | 973 | 3 | Coast and strip setup 224, meadow and woodland patches 91, special lakes and river 156, five layout calls 24, drawing and detail sprites 248, collision 69, surface lookup 67, trail emission and aging 94 |
| [Dog and fetch](../src/fetch.lua) | 940 | 916 | 24 | Pursuit and bark 113, obstacle routing 114, meeting and ball transfers 166, flight and rebounds 106, surf and retrieval 84, holding and throwing 80, drawing 211, setup 42 |
| [Fishing](../src/fishing.lua) | 641 | 585 | 56 | Fisherman and his encounter 204, player casting and reeling 157, player drawing 140, shared tackle and catch 65, variables and bite timing 19 |
| [Landing and walking](../src/island.lua) | 584 | 531 | 53 | Movement and boarding 198, shore scene 194, landing 124, hut drawing 15 |
| [Sky and ocean](../src/sea.lua) | 530 | 530 | 0 | Water projection and colour 154, large clouds 149, horizon clouds 95, glints 82, sky bands and setup 50 |
| [Garden](../src/garden.lua) | 356 | 361 | −5 | Soil, growth sprites and hearts 200, planting and lifetime 126, plot setup 35 |
| [Compass](../src/compass.lua) | 349 | 292 | 57 | Markers and labels data 164, scale, frame, needle and marker loop 128 |
| [Ending](../src/ending.lua) | 240 | 227 | 13 | Camera, actors and merging hearts 164, timing and controls 63 |
| [Seated boy](../src/sailor.lua) | 337 | 190 | 147 | Pose, hands and leaning strips 175, three drawing definitions 15 |
| [Shared helpers](../src/data.lua) | 75 | 174 | −99 | Drawing routine 89, number rows 26, input 24, direction 21, distance 14 |
| [Game flow](../src/main.lua) | 159 | 159 | 0 | Updates 76, startup and debug menu 50, drawing 23, palettes 10 |
| [Ghost](../src/ghost.lua) | 158 | 141 | 17 | Following and proximity 90, figure and hearts 51 |
| [Shared hearts](../src/hearts.lua) | 129 | 129 | 0 | Placement 67, dither and ink 33, fade timing 24, masks 5 |
| [Temporary start](../src/preview.lua) | 46 | 46 | 0 | Place the boy west of the clearing with the route visited |
| **Total** | **8,192** | **7,789** | **403** | **4.9% of the cartridge recovered** |

One layout string per island costs just one token for its contents. Deleting a meadow, shrinking a lake or shortening a crossing generally saves **zero tokens**. Those changes can affect compressed bytes, memory or pacing. The expensive part is the code that makes terrain, movement and encounters work.

## What individual cuts could buy

These are independent estimates from counting modified source in temporary copies with PICO-8 INFO. The playable cartridge keeps all of them. The estimates include relevant calls and setup where practical. They exclude replacement art, new behaviour, rebalancing and any repairs a cut would require. Nested choices overlap. For example, removing all fishing includes the player's rod.

| Possible change | Tokens | What the player would lose |
|---|---:|---|
| Remove fetch and the dog | 971 | First encounter, bark, ball and chase. The island and its icon remain. |
| Remove all fishing | 635 | Both rods, the fisherman and the third encounter. The lake remains. |
| Remove planting | 370 | The garden, the timed bloom and the fourth encounter. The island remains. |
| Keep the fisherman, remove the player's rod | 314 | The boy can watch the fisherman but cannot fish alongside him. |
| Remove the entire compass | 294 | Bearings, discovery clues and the route back to known islands. |
| Remove the wake | 276 | The two curved trails behind the boat. Stern splashes remain. |
| Remove the seated boy | 194 | The central sailing figure, arms and tiller. A simpler replacement would use some of this saving. |
| Keep the compass scale alone | 175 | All island icons, arrows and question marks. |
| Remove the ghost | 172 | The second encounter, including following and fading. |
| Remove the large clouds | 149 | The high drifting layer. Low clouds remain. |
| Remove land and swimming trails | 144 | Surface feedback behind both boy and dog. |
| Remove beach rings at sea | 128 | Shallows, surf and sand around the projected rocks. |
| Remove dog detours | 113 | The dog can get stuck behind trees or shorelines. Unsafe without a substitute. |
| Discover every island straight ahead | 104 | An old island can hide a new one. |
| Remove horizon clouds | 95 | The low clouds that stay at fixed world bearings. |
| Simplify tall cliffs | 94 | Hanging vegetation and dark vertical accents. The facets and rim remain. |
| Remove sea glints | 82 | Bright streaks between the animated crests. |
| Remove the gradual horizon reveal | 76 | Islands appear abruptly at the visibility boundary. |
| Remove stern splashes | 69 | Small white flickers at speed. The wake remains. |
| Remove scattered shore stones | 61 | Loose rocks on the first four islands. |
| Remove the pennants | 61 | The fluttering flag at sea and on the moored boat. |
| Remove sail seams | 49 | Curved stitching. Sail shape and shading remain. |
| Remove the broken reflection | 48 | Animated lines under the stern. The hull shadow remains. |
| Restore the ocean start | 46 | The temporary shortcut to the ending. |
| Hide the hut at sea | 44 | The distant clue to the fifth island. The clearing stays intact. |
| Remove compass edge arrows | 42 | Turn direction for off-scale islands. |
| Remove debug mode | 36 | The pause toggle and tenfold boost. |
| Remove compass stacking | 36 | Nearby icons can obscure each other. |
| Stop the ball at the trees | 33 | The first rebound. Obstacle collision remains. |
| Remove inland water glints | 33 | Shimmer on overhead water. |

**Decision guide.** Try the intro and audio first. If the shortfall is small, compare a version without sail stitching and the broken reflection, worth about 97 together. If it is substantial, watching the fisherman instead of joining him is a 314-token experiment with a real change in meaning. A shorter crossing saves no code. Keep the ending, the earlier meetings and the dog's ability to find his way until there is a specific shortfall.

## Measurement notes

The source totals come from PICO-8 INFO with the same diagnostic prefix subtracted from each count. They sum to the native whole-cartridge count. The budget tool measures compressed bytes from a separate uninstrumented export. The largest sampled frame cost was about 63% while the ghost followed the boy, with the island approach around 62% and the joined heart around 60%. These are short samples with inactive modules omitted for diagnostics. They do not establish worst-case performance or verify visual equivalence. The audio limits follow the installed PICO-8 manual under SFX Editor, Music Editor and Audio.
