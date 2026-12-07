# Art Bible - AfternoonStudy

Brief: cozy afternoon study / reading room in an old European townhouse. Warm late-afternoon sun through tall
windows, worn wooden floor, bookshelves, a reading armchair, a writing desk with a lamp, house plants and small personal
clutter. Calm, inviting, photoreal. VTuber talk-stream background with a clear, softly lit area where the avatar stands.

Reference board: `art/reference_board.png` (sources and what each image is for: `art/refs/SOURCES.json`; per-tile roles in
section 13). Revision r1: off-brief references replaced, see section 13.
Machine-readable targets: `art/style.json`. Asset list: `art/asset_plan.json`.

## 1. Mood
Quiet, warm, unhurried: the hour when someone has just put the kettle on and sits down to read. Inviting, not
nostalgic-gloomy and not a showroom. The room should feel owned: books with gaps, a cup on the side table, an open
notebook, a throw over the chair arm. Calm overall; small details reward a second look but never compete with the
avatar.

## 2. Time, era, region
- Time of day: late afternoon, about 1.5 h before sunset, clear sky. Sun low (18 deg) and warm (3800 K), not orange sunset.
- Place: a Central-European townhouse flat (Berlin / Vienna / Prague "Altbau"), built about 1890-1910: 3.4 m ceiling,
  ivory cornice, tall timber double-casement windows with transoms and deep plaster reveals, herringbone oak parquet,
  cast-iron radiators under the windows.
- Furnishing: inherited antiques (1900s-1950s), walnut and mahogany, leather and wool, brass, linen. No modern
  electronics in view.

## 3. Realism and wear
- Realism: photoreal-scan PBR at Poly Haven quality. Every sourced asset must look like it came from the same scan
  library. Reject stylized, low-poly, PSX, toon, hand-painted or "game-ready marketplace" looking assets, even good ones.
- Wear: 2/5, lived-in and cared for. Floor finish dulled along foot-traffic paths, softened edges on furniture, slightly
  faded textiles, brass with patina. No grime, cracks, peeling paint, water stains, brick reveals, dust layers or
  abandonment (reference 01 is used for palette and light only, not for its decay).

## 4. Palette (albedo; value = sRGB luminance range)
| Role | Hex | Value range | Approx. share of frame |
|---|---|---|---|
| Walls: lime-wash sage/olive plaster, kept desaturated | #5E6B52 | 0.28-0.45 | 30-40% |
| Trim, ceiling, window frames, cornice: warm ivory satin paint | #E4D9C3 | 0.72-0.86 | 10-15% |
| Floor: worn honey-oak herringbone | #8E5F38 | 0.30-0.48 | 15-20% |
| Furniture: dark walnut / mahogany | #4B3022 | 0.15-0.28 | 15-20% |
| Accent: cognac leather, book spines, rug madder | #8A4B2A | 0.25-0.40 | 5-10% |
| Metal: aged brass | #B08D57 | 0.45-0.62 | <3% |
| Foliage: house-plant green | #4E6B3C | 0.22-0.42 | 3-6% |

Value variants on the palette board are clamped to each role's range; the ivory light variant is #E5DAC4 (0.858): nothing on
the ivory scale goes above 0.86.
Wall-colour evidence: refs 01 (deeper, cooler green) and 04 (lime-wash mottling, yellower and lighter) bracket the target;
the target is the hex above, not either photo. Refs 02, 03, 06 and 07 supply architecture and light, not wall colour.

Accents (each <= 5%): faded madder rug #8C4A3C, oat linen #CDBFA6. Light colours: sun #FFCF94 (3800 K), sky fill
#B9CBE3 (7000 K), practicals #FFB46B (2700 K).
Value structure (check on gray sheets): mid-dark walls and furniture, mid floor, light trims and sun patches; the
brightest areas are the windows and the sun patches; the avatar's face must be the brightest *subject* area after them.

## 5. Material vocabulary
Lime plaster (matte, low-frequency mottling, smoothness 0.05-0.15) - ivory satin-painted wood trims (0.40-0.50) -
waxed oak herringbone (0.30-0.45, duller traffic paths; Poly Haven herringbone_parquet gets _Color #FFF0E7 - warmer,
saturation about +15% - to land near #916C4E) - walnut/mahogany satin (0.40-0.55) - cognac/dark-brown
leather (0.35-0.50) - aged brass (metallic 1, 0.55-0.70) - linen and wool (0.0-0.10) - terracotta and glazed ceramic -
cloth-bound and leather-bound books - old clear glass with a faint green tint.
Not allowed: chrome, plastic, glossy lacquer, glass tabletops, laminate, concrete, neon, saturated primaries,
pure white (>0.9) or pure black (<0.03) albedo.

## 6. Lighting key
- Sun: one Directional, Euler(18, 96, 0), 3800 K, intensity ~1.6, **Baked** (decided r1; Mixed only if baked patch edges
  come out too soft). It enters through the two windows on the -X wall and lays long raking patches across the parquet
  toward +X, climbing onto the desk wall (reference 05 - grayscale - for the streak shape, reference 01 for floor patches).
- Shaft geometry (r1, window 1 at z -0.75): at x = 0 the window-1 shaft covers z -1.74..-0.44 (0.44 m behind the avatar
  spot) and the window-2 shaft z 1.41..2.71 (in front). The only back-wall streak is at x >= 2.51, y <= 1.28, beside the
  +X bookcase and outside every warudo_front framing. The old Euler(18, 100, 0) put a streak at x >= 1.05 inside the frame.
- Fill: sky through the windows (7000 K, bluish), baked GI bounce from the floor gives the warm lift. Key:fill ~4:1 in
  sun patches, ~2:1 on the avatar zone.
- Practicals (baked, low, 2700 K): brass desk lamp on the writing desk; floor lamp beside the armchair. They add warm
  pools in the darker corners and visible glow on their shades; they are not the main light.
- Avatar zone: the spot [0,0,0] lies between two sun shafts (one patch in front, one behind on the floor). The avatar
  is lit by window bounce: soft, warm, face readable, no hard sun stripe across the face. Realtime lights in total <= 3.
- Exposure targets for captures: mean luminance 0.30-0.50, clipped fraction <= 0.02 (windows may clip), avatar-zone
  median 0.40-0.60. Warudo adds its own post-processing: keep environment PP minimal.
- Exterior: a sky dome mesh (Warudo ignores the skybox) using EnvHarness/SkyDomeEquirect - unlit, emissive equirect texture
  from a Poly Haven late-afternoon HDRI with trees or European facades (ref 02 shows the target: leafy, bright, readable).
  Slightly overexposed through the glass so it reads as "outside", never a hard-clipped flat white like ref 01. The dome
  also feeds the baked sky GI.

## 7. Space and layout (metres, Unity axes; avatar at [0,0,0] faces +Z, cameras look toward -Z)
- Room: x -3.2..3.2 (6.4 m), z -2.0..6.0 (8.0 m), ceiling 3.4 m. Floor at y 0.
- Back wall z = -2.0 (the backdrop of every Warudo framing): two tall walnut bookcases at x +2.45 and x -2.45 (moved in blockout from +-1.75: they sat behind the head in warudo_left/right)
  (1.1 m wide, 2.3 m tall); between them a calm sage plaster panel with a low walnut sideboard (top <= 1.0 m, 2-3
  objects) and one gilt-framed landscape hung high (bottom edge >= 2.3 m).
- Window wall x = -3.2 (screen-right in warudo_front): two tall windows, centres z -0.75 and z 2.4, 1.3 m wide, sill
  0.55 m, 2.6 m tall, 0.35 m reveals, radiator under each. Linen drapes TIED BACK to the sides (ref 06); no sheer across
  the glass (window 1 none, window 2 at most one sheer gathered to the side) so the sun patches stay crisp.
- Reading nook (by window 1, screen-right): armchair around (-2.2, 0, -0.5) angled toward the room, ottoman, round
  side table with tea set and a book, floor lamp behind, large plant on the pier between the windows (-2.82, 0, 1.05) (the corner now holds the -X bookcase; blockout), throw + cushion.
- Writing desk (screen-left): desk on the +X wall around (2.75, 0, 0.6), chair pulled out, brass lamp, notebook and
  papers, globe, book stack, small plant, two small frames above.
- Door: +X wall, centre z 4.4 (closed). Front wall z +6.0 plain.
- Floor: faded Persian/Oushak rug about 2.0 x 3.0 m roughly under the avatar zone and toward the nook.
- Depth layers for every framing: foreground (rug edge, nook/desk edges in side views), midground (avatar, armchair,
  desk), background (bookcases, sideboard, windows). Rule of odds for clusters (3-5 objects), objects touch surfaces,
  nothing floats or interpenetrates.

## 8. Camera plan (Warudo)
Avatar standing at [0,0,0], facing +Z. Framings captured by the harness rig:
- front: 2.6 m in front, camera height 1.45 m, FOV 40 (talk-stream default) - shows the back wall nearly edge to edge.
- wide: 5.5 m, height 1.7 m, FOV 50 - whole room story: windows + sun patches right, desk left, bookcases behind.
- left / right: +-35 deg at 3.2 m, FOV 45 - right view shows the window wall and reading nook; left view the desk wall.
- Composition: the avatar sits in a quiet vertical band; the strongest light shapes (windows, sun patches) are off to
  screen-right and on the floor, leading the eye back to the avatar. No sun streak on the back wall inside the front
  framing (see section 6 shaft geometry); blockout re-checks this and the head clearance on warudo_front/wide.

## 9. Keep clear behind the avatar
- No props within 1.0 m of the avatar spot (the rug may pass underneath).
- In warudo_front the head (and hair) projects onto the back wall at roughly x -0.8..0.8, y 1.1..2.3: only plain sage
  plaster there - no shelf edges, frames, lamp shades, plant leaves, window mullions or bright sun stripes.
- Sideboard top objects stay below 1.0 m; the painting stays above 2.3 m.
- No high-contrast or high-frequency detail (book rows, patterns) directly behind the head in any warudo_* view.

## 10. Density and storytelling
Medium density: the full shelves of reference 07 and the desk of reference 03 are the upper limit, the calm back wall of
reference 04 (one chest, two frames) the lower. Stories: "reading break"
(tea, open book face-down, throw on the chair arm), "letter writing" (open notebook, pen, papers, lamp on), "a collector's
shelves" (books with gaps, a few objects, a trailing plant). Repetition of the same mesh must not read: vary rotation,
scale (+-5%), tint, and mix two book assets.

## 11. Forbidden looks
Showroom/catalogue cleanliness; modern minimalist or Scandinavian white furniture; chrome/plastic; screens, speakers,
AC units, cables, pipes; neon or RGB light; saturated primaries; grime, damage, horror/abandoned mood; fog-heavy haze;
"golden-hour orange everything" (keep walls readable as sage); stylized, low-poly or AI-generated meshes; mixing
scan-quality assets with clean CG marketplace assets; busy detail behind the avatar's head; pink/black materials.

## 12. Sourcing feasibility (CC0 / CC-BY)
- Poly Haven (CC0) covers: desk chair (GreenChair_01, Kirill Sannikov vintage set), ottoman (tint toward #8A4B2A), sideboard
  (GothicCommode_01 / vintage_wooden_drawer_01), books (book_encyclopedia_set_01, decorative_book_set_01), plants
  (potted_plant_01/02/04), tea set, frames, brass candleholders/vase, herringbone_parquet, painted plaster, ceiling
  plaster, HDRIs.
- Sketchfab (CC-BY only, attribution in CREDITS.txt), named r1 candidates (board tile 12):
  - reading armchair: gabszf "Leather armchair" cb7ec199 (16.5k, worn tan club chair, primary); gluma "Leather Armchair
    (gamedev)" b7235310 (23k chesterfield, alt). Poly Haven ArmChair_01 rejected (fabric; needs heavy repaint).
  - desk lamp: dusan.lamos "Vintage desk lamp" c53c0856 (3.2k, brass banker's lamp with muted sage glass, primary);
    Mad_Lobster_Workshop "1920s Brass Desk Lamps Type A" 02b7659d (amber shade, alt).
  - rug: nrecord "Persian Rug" fe13eecf (photographed, faded indigo/sage field, tan border, primary). Fallback: procedural
    rug - CC0 Poly Haven hessian_230 / rough_linen weave with a painted faded Oushak medallion mask in palette colours.
  - writing desk, floor lamp, throw, cushions, globe: searched in asset_research; each must pass the scan-realism check,
    otherwise procedural (throw: polyhaven knitted_fleece / wool_boucle; cushions: rough_linen / velour_velvet, CC0).
- Procedural/custom: room shell, cornice/skirting/picture rail, windows, radiators, door, bookcases, curtains; fallbacks
  for desk, lamps, rug, side table.
- Heavy scans to decimate: decorative_book_set_01 (112k), potted_plant_01 (96k), potted_plant_02 (70k), tea_set_01
  (40k) - within budget after normalization (maxHeroTris 60k, maxPropTris 20k, foliage 30k).

## 13. Reference board roles (r1)
Every tile agrees with the palette or is reduced to the one thing it is used for:
| Tile | Source | Used for |
|---|---|---|
| 01 | Poly Haven HDRI photo_studio_loft_hall (crop) | wall colour depth, wing chair + desk, floor sun patches (ignore AC unit, decay, clipped window) |
| 02 | Pexels 4916283 (crop) | Altbau tall casement windows with transoms, ivory frames, radiators under the sills, herringbone, leafy exterior |
| 03 | Pexels 30739545 | deep-reveal window beside a built-in bookcase, warm lamp |
| 04 | Pexels 18016885 (crop) | sage lime-wash mottling and the calm back-wall composition: one mahogany chest, two frames, pendant |
| 05 | Pexels 33010357 (crop, grayscale) | shape of the raking window streaks only - colour removed on purpose |
| 06 | Pexels 13260841 | drapes tied back, low warm sun, brass/turned-wood floor lamp with pleated linen shade |
| 07 | Pexels 36472451 | dark wood shelving, hardback spine range, tall bright window |
| 08 | Poly Haven herringbone_parquet | floor material; cooler than target - apply the parquet tint (section 5) |
| 09 | Poly Haven prop collage | realism/material vocabulary only, not a selection (ottoman gets a cognac/dark-brown tint; no floral oil lamp) |
| 10 | generated | palette chips with clamped value variants, accents and light colours |
| 11 | Pexels 12692673 | hero armchair material: worn cognac tufted leather on walnut, Persian rug edge |
| 12 | Sketchfab thumbnails | named hero candidates: club chair (gabszf), chesterfield (gluma), sage-glass banker lamp (dusan.lamos), Persian rug (nrecord) |
Rejected in r1 (kept in `art/refs_rejected/`): white-walled Scandinavian nook with clamp lamp and panel radiator, a night-lit
cafe with rattan/fan/boombox/plastic planter, an orange-dusk room with a red toy keyboard, a white Altbau nook with drawn sheers
and white upholstery.
