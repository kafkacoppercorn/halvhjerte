# How we put cliffs on a 128 × 128 sea

In Prototype 04, the first island was three squashed ovals and two palm trees. We could sail right around it. The trouble was, we’d get much the same postcard from every direction.

For Prototype 05, we wanted to see the island in three dimensions and bring the boat closer so we could see more detail. That left a rather small patch of screen in which to build a mountain.

Here’s the dog’s island today. Keep an eye on the tallest peak.

![From the south, two peaks and two pines. From the east, the peaks overlap. From the north, the tallest peak is on the right and both trees are hidden.](files/bearings.png)

*Looking north, west and south from the same distance. Both illustrations here are reconstructions from the Prototype 68 geometry, with the boat, sky details and waves left out for clarity.*

The cliffs really are 3D. The pines are flat pictures. The beach is a handful of horizontal lines. The trick was getting all three to agree on where the camera was.

## A mountain in five numbers

Here’s the entire description of the tallest peak on the left in that first view, straight out of [`init_land()`](../src/land.lua).

```lua
-12,-13,22,58,-5
```

Start at the centre of the island. Go 12 units west and 13 north. Give the rock a radius of 22 and a height of 58. Make it lean 5 units west.

![The first peak as a wireframe, then filled with flat colours, then finished with a bright lip, trailing grass and a dark base.](files/cliff.png)

*Left to right, the same rock with its triangle edges exposed, filled in, and dressed with a few strokes of greenery.*

Imagine making it out of cardboard. Cut out an octagon for the base. Make a second one about half as wide, lift it up and slide it a little to the west. Join the two rims. Put a point just above the upper rim and connect all eight corners to it. That’s **17 points** for a whole mountain.

A perfectly regular version looks suspiciously like a flowerpot. So we use sine and cosine to vary the radius at each corner and the height of the upper rim. The variations depend on the rock’s location and the corner number. Sail away and come back and you’ll find exactly the same crooked skyline.

## The one division that sells the distance

If you’ve used CSS `perspective`, you’ve already met the idea behind our camera. We do the arithmetic ourselves for each of those 17 points.

First we describe the point from the camera’s point of view. How far to the right is it? How far **ahead** is it? How high above the water? When you turn the boat, the first two answers change even if you haven’t sailed an inch.

Here’s the heart of `draw_rock()`, translated into JavaScript and stripped of pixel rounding.

```js
const scale = 96 / ahead
const screenX = 64 + right * scale
const screenY = 44 + (25 - height) * scale
```

The camera sits 44 units behind the boat and 25 above the sea. Pixel 64 is the horizontal middle of the screen. Row 44 is the horizon. That second 44 is a coincidence. The 96 is our lens setting, much like a zoom control.

Take a point 10 units to the right at water level.

| Distance ahead of camera | Pixels per unit | Screen position |
| ---: | ---: | ---: |
| 192 | 0.5 | (69, 56.5) |
| 96 | 1 | (74, 69) |
| 48 | 2 | (84, 94) |

As we close in, the point moves right and down. Now look at what happens to a summit higher than 25. The subtraction goes negative. Screen coordinates increase downwards, just like in a browser, so the summit moves **up**. One division pulls the beach towards your feet and sends the peak towering over you.

## Painting with a ruler

Each wall of our cardboard mountain has four corners. Draw a diagonal across it and we have two triangles. Give one a darker colour and suddenly the wall seems to have a crease that catches the light. The shades are baked into an eight-entry colour list. There’s no sun to track.

How do you fill a triangle with a function that only draws lines? [`face()`](../src/land.lua) sorts its corners from top to bottom. Imagine sliding a horizontal ruler down the triangle. Draw between the two places where the ruler crosses an edge. At the middle corner, one edge ends and a new one takes over. Keep going until the line shrinks to a point.

Then a bright line along the rim, a darker one just below it and a few short strokes hanging down the face turn the upper edge into turf. Those last few pixels do a surprising amount of work.

## Where did the trees go?

Look back at the third view. Both pines are still there. We drew them first.

We sort the rocks and trees from farthest to nearest, then paint over whatever’s already there. It’s the same idea as assigning CSS `z-index` values based on distance and recalculating them every frame. Game developers call this the **painter’s algorithm**.

Each pine is one 13 × 16 pixel picture, scaled by the same `96 / ahead` as the rocks and positioned by the foot of its trunk. It always faces the camera. We even use the same picture for both trees, with different size multipliers.

There’s a catch. We sort a whole rock by its centre. If two rocks interlock, the nearer centre can win even where a piece of the other rock should poke through. That’s the compromise we get for making one decision per rock instead of one per pixel.

## The beach is the camera equation backwards

For a rock we know where a point is and want its screen row. For the water we’re already drawing a particular row and want to know how far away it is. Set `height` to zero in the earlier formula and rearrange it.

```js
const ahead = 2400 / (screenY - 44)  // 2400 = 25 × 96
```

Row 56 is 200 units away. Just 12 pixels lower, row 68 is only 100 units away. That’s why the waves bunch up towards the horizon. [The sea](../src/sea.lua) samples a repeating picture of water at those distances.

[`beach()`](../src/land.lua) uses that same distance to slice through a set of circles on the water. Picture cutting across a round pizza. Through the centre you get the full width. Near the edge you get a short strip. Miss it entirely and you draw nothing.

On each row we draw the widest strip first, then paint progressively shorter strips of white surf, sand and grass over it. The surf radius oscillates between 41 and 43 units. Two units of movement and the whole beach breathes.

## The bit we cheated

A flat sea gives us a problem. There’s no curvature to hide a distant island. When the game places the ghost’s island 530 units ahead, the whole thing could pop into existence at once.

So we lower the drawing by ten pixels and hide everything below row 48. Every ten units you sail towards it, we lift it another pixel. The summit peeks out first. By 430 units the trick is over and ordinary perspective takes it from there.

And when you land, we change sets completely. The cliffs stay out at sea. The sailor walks across a separate [overhead map](../src/terrain.lua), 609 pixels wide.

That’s my favourite part of how this turned out. We kept the freedom to walk around a big island and gave it a silhouette you can recognise from a boat. The two versions only have to agree for the instant you step ashore.
