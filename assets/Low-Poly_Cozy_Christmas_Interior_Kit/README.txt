LOW-POLY COZY CHRISTMAS INTERIOR KIT  (version 1.0, 14 November 2026)
by Code-Built Props

32 low-poly models for a cosy living room at Christmas: modular walls (plain, window with curtains,
door with a wreath), a plank floor tile and a wall garland; a brick fireplace with stockings and a
fire, an indoor Christmas tree, a sofa, a wing armchair, a rocking chair, an upright piano and its
stool, a bookshelf, tables and a reading lamp; and the small things: presents, firewood, fire tools,
candles, a toy train on its track, a rocking horse, a teddy bear, a snow globe, a gingerbread house,
cookies and milk, a cocoa mug, a valve radio, a stack of books, a sleeping cat and a dog in its bed.

HOW IT WAS MADE
Every model was built by an AI (Claude, by Anthropic) writing Python code for Blender. No downloaded
models, textures or generated images were used: the shapes and the 64x64 palette texture all come from
that code. A person (the shop owner) only uploads the files.

WHAT'S IN THE ZIP
  GLB/        one .glb per model (texture embedded; Godot, Unity with glTFast, three.js, Blender)
  FBX/        one .fbx per model, with CBP_Palette.png beside them (Unity, Unreal)
  OBJ/        one .obj + .mtl per model, with CBP_Palette.png beside them
  Textures/   CBP_Palette.png, the one shared 64x64 palette texture, and CBP_Palette_Emission.png,
              its glow mask for night scenes
  Blend/      christmas_interior.blend: every model in the "Kit" collection, plus the sample room
              ("Display" collection) used for the preview images
  Preview/    cover and preview images
  LICENSE.txt CC0 1.0 (public domain)

SPECS
  - 32 models, 14,758 triangles in total (120 to 1648 each)
  - One material (CBP_Palette) and one 64x64 texture for everything. Each face's UVs sit in the
    centre of one colour cell, so you can recolour the whole kit by painting the PNG (the wallpaper
    is one cell, the sofa another). Use point/nearest filtering if colours bleed at a distance.
  - The same palette as the other Code-Built Props kits (harbour, winter market, railway): one
    material can serve all of them in one scene. The winter market kit's cottages are the outside
    of this room.
  - Night lights: Textures/CBP_Palette_Emission.png is white in the "lit" colour cells (the fire,
    the lamp, candle flames, tree lights, the garland's lights, the radio dial) and black elsewhere;
    use it as an emission mask, as in the night preview, and add a warm point light at the fire.
  - Real-world scale in metres, scale applied (1,1,1), no rotation, flat shading, no modifiers.
  - One mesh object per file, named like the file. Fronts face -Y (Blender) / +Z (glTF).
  - Origins: at the base of each model (lowest point at 0), centred, except the walls and garland.
  - WALLS (Wall_Plain, Wall_Window, Wall_Door): 2.0 m long, 0.2 m thick, 2.6 m high. Each runs along
    +X from its origin, which sits at the start of the wall, on its centre line, at floor level; the
    room side faces -Y. The next piece starts at +2.0 on X. For a corner, let one wall run 0.1 m past
    the corner and start the turned piece (rotated -90 degrees) on that wall's room face; the
    sample room in the .blend shows it.
  - Wall_Garland: 2.0 m along +X from its origin, back flat at y = 0; hang it against a wall's room
    face (y = -0.13 from the wall's centre line), top at the height you like (it is 0.40 m tall).
  - Floor_Planks: a 2.0 x 2.0 m tile, 0.08 m thick, origin at its bottom centre; tiles meet edge to
    edge every 2.0 m. Stand furniture on z = 0.08 when it sits on these tiles.

MODELS (size in metres, x by y by height, and triangles)
  Floor_Planks            2.00 x 2.00 x 0.08    204
  Wall_Plain              2.00 x 0.27 x 2.60    204
  Wall_Window             2.00 x 0.45 x 2.60    432
  Wall_Door               2.00 x 0.27 x 2.60    468
  Wall_Garland            2.06 x 0.15 x 0.40    668
  Fireplace               2.07 x 1.05 x 2.52    832
  Christmas_Tree_Indoor   1.37 x 1.37 x 2.29   1084
  Sofa                    1.99 x 0.90 x 1.02    324
  Armchair                0.86 x 0.86 x 1.16    228
  Rocking_Chair           0.64 x 1.00 x 1.23    408
  Upright_Piano           1.56 x 0.74 x 1.50    652
  Piano_Stool             0.60 x 0.34 x 0.52    120
  Bookshelf               0.96 x 0.36 x 2.23    816
  Coffee_Table            1.01 x 0.60 x 0.45    220
  Side_Table              0.50 x 0.50 x 0.62    120
  Floor_Lamp              0.51 x 0.51 x 1.68    352
  Rug_Oval                2.40 x 1.60 x 0.02    532
  Gift_Pile               0.90 x 0.56 x 0.47    360
  Firewood_Basket         0.66 x 0.43 x 0.46    232
  Fire_Tools              0.29 x 0.28 x 0.81    290
  Candle_Trio             0.34 x 0.34 x 0.35    332
  Toy_Train               1.33 x 0.73 x 0.21   1648
  Rocking_Horse           0.94 x 0.30 x 0.92    492
  Teddy_Bear              0.30 x 0.29 x 0.42    376
  Snow_Globe              0.16 x 0.16 x 0.21    316
  Gingerbread_House       0.34 x 0.28 x 0.26    504
  Cookies_And_Milk        0.36 x 0.27 x 0.13    556
  Cocoa_Mug               0.14 x 0.09 x 0.17    448
  Radio                   0.32 x 0.19 x 0.35    268
  Book_Stack              0.30 x 0.23 x 0.22    252
  Cat_Sleeping            0.37 x 0.35 x 0.19    316
  Dog_Bed                 0.89 x 0.75 x 0.27    704

TESTED
Every GLB, FBX and OBJ file (96) was re-imported into a clean Blender 5.3 and checked: one object, the
right size, the origin where it should be, and the texture found.

LICENSE
CC0 1.0 Universal (public domain dedication). Use the models in anything, commercial or not, change
them, no credit needed. A mention of "Code-Built Props" is welcome but not required.

Found a problem? Leave a comment on the itch.io page and it will be fixed.
