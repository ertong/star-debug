# Device images

The dish and router pictures on the General tab are in
[`star.debug/assets/images/devices/`](../star.debug/assets/images/devices/). They are upscaled
from the product renders in the official Starlink Android app. `StarlinkModel.dishImage` and
`StarlinkModel.routerImage` in [`starlink_model.dart`](../star.debug/lib/utils/starlink_model.dart)
choose an image from the hardware version. This page explains how to rebuild the images, for
example when the Starlink app ships a new model.

## Sources

The renders are drawable resources in the Starlink app: 200x200 transparent PNGs, mdpi only.

| Starlink resource | StarDebug asset | Model |
| --- | --- | --- |
| `app_assets_dish_dish_v2` | `dishy_v2.png` | Standard Circular (rev1, rev2; also the default) |
| `app_assets_dish_dish_v3` | `dishy_v3.png` | Actuated (rev3) |
| `app_assets_dish_dish_hp` | `dishy_hp.png` | High Performance, actuated |
| `app_assets_dish_dish_hp_flat` | `dishy_hp_flat.png` | High Performance, flat |
| `app_assets_dish_dish_v4` | `dishy_v4.png` | Standard 4 (rev4) |
| `app_assets_dish_dish_v4hp` | `dishy_v4_hp.png` | HP v4 (rev4_hp) |
| `app_assets_dish_dish_v5` | `dishy_v5.png` | V5 (rev5) |
| `app_assets_dish_dish_mini1` | `dishy_mini.png` | Mini and Mini 2; also the routers built into them |
| `app_assets_router_gen1` | `router_gen1.png` | Router 1 (v1) |
| `app_assets_router_gen2` | `router_gen2.png` | Router 2 (v2; also the default) |
| `app_assets_router_gen3` | `router_gen3.png` | Router 3 (v3) |
| `app_assets_router_gen4` | `router_gen4.png` | Router 4 (v7*) |
| `app_assets_router_mini` | `router_mini.png` | Router Mini (v5) |

The app has no 2D render of Mini 2, so it shares the Mini image.

## Why upscaling is needed

The renders leave a lot of empty space around the device. Flat dishes are only 37 to 45 px tall
inside the 200 px canvas; the Mini is 73x37 px. StarDebug draws each image 50 dp high, which is
150 px on a 3x screen, so every render needs cropping and enlarging.

## Cropping

For each render:

1. **Darken the rim.** For every pixel with alpha below 12, set the colour to black. The renders
   combine a black soft shadow with a thin, nearly transparent light rim around the device. If
   that rim is kept, it turns into a dotted line when enlarged.
2. **Frame the device.** Take the bounding box of pixels with alpha above 24. This covers the
   solid device but not the faint shadow tail or stray pixels.
3. **Square it.** Make the square side `int(max(w, h) * 1.10) + 4`, centre it on the bounding box,
   and crop that square from the original. Do not crop to the box and paste it onto a new canvas:
   cropping from the original keeps the faint shadow around the device, and the area beyond the
   canvas comes out transparent.

## Upscaling

[Real-ESRGAN](https://github.com/xinntao/Real-ESRGAN) works on RGB images, so colour and
alpha are upscaled separately:

1. **Split.** Flatten the square crop onto a grey matte (128,128,128) to make the RGB input. Save
   the alpha channel as a separate greyscale RGB image.
2. **Upscale.** Run both images through `realesrgan-ncnn-vulkan` (release v0.2.5.0) with the
   general model at 4x: `-n realesrgan-x4plus -s 4`. The ncnn build runs on a CPU Vulkan driver
   such as Mesa lavapipe, so no GPU is needed.
3. **Blend.** Real-ESRGAN gives crisp, clean outlines, rims, legs and kickstands, but it makes up
   shapes for small details: on Router 4 it merges the two face rings into one and turns the round
   LED square. So use it only near the outline:
   - **Outline band:** take the colour and the alpha from Real-ESRGAN.
   - **Interior:** take the colour from a Lanczos 4x enlargement of the same crop, with an unsharp
     mask (radius `max(1, side/300)`, 60 %, threshold 1).
   - **Mask:** pixels with alpha above 0.98 in both versions, eroded by 3.5 % of the side (a
     minimum filter) and feathered by a Gaussian blur of a third of that. The feathering hides the
     join.
4. **Remove the matte.** Compute `colour = (rgb - (1 - a) * 128) / a`. Where alpha is below 0.05,
   use black instead: the formula is unstable there, and those pixels are the soft shadow anyway.
   Set alpha below 0.01 to 0.
5. **Resize.** Scale to 512x512 with Lanczos and save as an optimised RGBA PNG.

Enlarging the input before Real-ESRGAN does not help: the face rings come out doubled. The
anime model (`realesrgan-x4plus-anime`) keeps LEDs round but makes the rings wobbly. Plain Lanczos
without Real-ESRGAN leaves beaded edges on the flat dishes.

## Checking the result

Look at every image at full size and at 150 px, on both a light and a dark background (StarDebug
defaults to dark mode). Check that:

- edges are clean, with no dots or halo;
- router face rings, the logo and the LEDs match the source render;
- the soft shadow is faint and has no hard cut-off.

[`starlink_model_test.dart`](../star.debug/test/starlink_model_test.dart) checks that every
image `StarlinkModel` can return exists.
