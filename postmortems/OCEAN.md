# How we sailed across 4 kilobytes of water

Take away the boat, the islands and even the clouds. Can you still tell which boat is moving?

![Two animated views of the same ocean. On the left the crests shimmer in place. On the right they rush towards the bottom corners.](files/sailing.gif)

*Left, sitting still. Right, sailing north at full speed. Both loops use the same wave animation. These are reconstructions from the Prototype 68 cartridge, cropped to the water and horizon, with the extra sparkles left out.*

Watch the bottom corners on the right. The water races past you there. Up near the horizon, you can barely tell you’re moving. That difference in apparent speed is doing most of the work.

## We used to have 430 waves

In the first prototype, every little wave had a position, a size and its own rhythm. We drew each one as a short horizontal line that grew and shrank. The boat moved across a sea seen from above.

For Prototype 03, you suggested trying a 3D perspective inspired by the SNES and Game Boy Advance. We kept the acceleration and steering intact so you could feel what the change of view alone did for sailing.

The idea we borrowed is often called **Mode 7**, after a graphics mode on the SNES. Imagine covering the floor with a repeating picture, then lowering your eye until you’re looking almost straight across it.

Here’s the entire floor of today’s ocean, enlarged four times.

![The flat repeating water pattern, with broken loops and short streaks of foam on blue.](files/water.png)

It’s 128 × 64 pixels. PICO-8 gives each pixel one of 16 colours, so two pixels fit in a byte. That’s 4,096 bytes for the artwork. If you’ve ever tiled a CSS background with `background-repeat: repeat`, you’ve built the first part of this ocean.

## How to tilt a picture with 80 horizontal lines

In [the islands postmortem](ISLANDS.md) we started with a point on a cliff and worked out where it belonged on screen. For the ocean we do the reverse. Pick a pixel on screen and ask **which bit of the picture should I see through it?**

The camera is level, 25 units above the water. The horizon is on row 44. Every pixel along a horizontal row looks the same distance *forward*, so we can work out the answer for a whole row at once.

Here’s a simplified version of [`draw_sea()`](../src/sea.lua) in JavaScript, with the camera pointing north.

```js
for (let y = 48; y < 128; y++) {
  const step = 25 / (y - 44)
  const ahead = 96 * step

  for (let x = 0; x < 128; x++) {
    const east = (x - 64) * step
    drawPixel(x, y, waterAt(cameraX + east, cameraY - ahead))
  }
}
```

The 96 is the same lens setting we use for the islands. The interesting number here is `step`. It tells us how far to walk across the original picture each time we move one pixel to the right on screen.

| Screen row | How far ahead we’re looking | Picture pixels per screen pixel |
| --- | ---: | ---: |
| 48, near the horizon | 600 units | 6.25 |
| 69 | 96 units | 1 |
| 119, near the hull | 32 units | ⅓ |

At the top we skip over six picture pixels at a time. At the bottom we might draw the same one three times. That’s how a little curl of foam becomes a broad streak as it approaches the boat.

PICO-8 has a lovely shortcut here. Its `tline()` function does the entire inner loop. Give it a starting point in the picture and a step in each direction and it draws a textured line. The real code divides the step by eight because `tline()` measures in eight-pixel tiles. **Eighty calls draw the sea.**

## Where the feeling of speed comes from

Let’s put a cork in the water and sail straight towards it. At full speed we cover one unit per frame, or 30 units a second. Here’s where that cork would appear over two seconds.

| Time | Distance ahead of camera | Screen row | Movement in the last second |
| --- | ---: | ---: | ---: |
| Start | 120 | 64 | — |
| One second | 90 | 70.7 | 6.7 pixels |
| Two seconds | 60 | 84 | 13.3 pixels |

We sailed exactly 30 units each second. The cork moved **twice as far on screen** in the second one. Put it a little to our right and it’ll also slide further right as it gets closer. Now imagine a few hundred corks and you have the rushing motion in those bottom corners.

## What happens when we turn?

![An animated checkerboard beside the ocean. Both swing through the same turn, with the horizon staying level.](files/turning.gif)

*Same camera, different floor. The boat stays in one spot and swings from side to side. The checkerboard makes the path of each square easy to follow.*

Facing north, reading a row of water means walking east across the picture. Turn the bow northeast and screen-right now points southeast. Each step takes us a little way across the picture **and** a little way down it. Sine and cosine give us those two amounts for any heading.

There’s one more wrinkle. Our camera trails 44 units behind the boat. Turn in place and the camera swings in an arc around you. You can see the nearby squares sweep sideways even though the boat hasn’t travelled anywhere.

The low clouds give your eye a useful reference. They have compass bearings. They slide across the horizon when you turn and stay put when you sail straight. The sea slips underneath them.

## Why the water moves when we stop

Go back to the left half of the first animation. Two small tricks keep it alive.

**The swell** nudges the starting point of each row sideways by less than half a picture pixel. Neighbouring rows are at slightly different points in the same slow oscillation, so a curved crest flexes along its length.

**The whitecaps** use a trick called palette cycling. Some of the bright pixels in the original picture belong to one of three groups. We change which colour each group displays, taking turns lighting them up from blue through pale grey to white. Think of three CSS custom properties shared by hundreds of tiny elements. Change three values and the whole sea shimmers.

In the game we add little glints over the top. Then there’s the one part of the water that remembers where you’ve been.

## The wake has a short memory

Once we’re moving fast enough, [the boat](../src/boat.lua) drops two flecks of foam into the water each frame, one on either side. Each drifts outwards and lives for a little under a second.

The important decision is what happens to the foam already in the water when we turn. We keep its position relative to the boat, measured along the world’s east and south axes. Each frame we add the foam’s drift and subtract the distance the boat moved on each axis. Only when we draw it do we look at the current heading.

So the old foam carries on in its original direction while the new foam follows the turn. Those two curved trails behind the stern are a tiny history of your steering. We never draw a curve.

## The last shortcut

Until Prototype 55, the game drew a fresh water pattern at startup from 24 broken loops and 46 little streaks. We were down to 123 spare code tokens, PICO-8’s allowance for the pieces of a program, and we still had encounters to build.

So we kept one pattern we liked, saved it in the cartridge and took out the code that made it. The swell, whitecaps, glints and wake all stayed.

Here’s the funny consequence. Sail due north at full speed and you cross the entire picture in just over two seconds. By then the crests have changed colour, the swell has shifted and every fleck of foam you left behind has disappeared. You’re already sailing across the same patch of water again.
