# 2D Retro & Combat Shaders (Godot 4 + Unity URP 2D) — Open-Core CC0 Starter

[![License: CC0-1.0](https://img.shields.io/badge/License-CC0_1.0-brightgreen.svg)](https://creativecommons.org/publicdomain/zero/1.0/)
[![Engines: Godot 4 + Unity URP 2D](https://img.shields.io/badge/Engines-Godot_4_%7C_Unity_URP_2D-blue.svg)](#engine-compatibility)
[![Pure Math: Zero External Textures](https://img.shields.io/badge/Textures_Required-Zero-orange.svg)](#why-zero-texture-shaders)

> **Native itch.io Bundle (Save $10.45 / 51% Off — No Redirect):** Get **all 6 full CC0 packs together for $9.99** (regularly $20.44 separately) directly on itch.io: [https://itch.io/s/251082/complete-indie-retro-game-dev-6-pack-mega-bundle-cc0](https://itch.io/s/251082/complete-indie-retro-game-dev-6-pack-mega-bundle-cc0)

**Pure-math, zero-external-texture 2D combat & retro shaders** for **Godot 4.x (`canvas_item`)** and **Unity URP 2D (SRP Batcher compatible)**, paired with a live **WebGL2 Shader Playground** on itch.io so you can tweak every uniform in your browser before importing.

<p align="center">
  <a href="https://p054007089.itch.io/2d-retro-combat-shaders-pack" target="_blank" rel="noopener">
    <img src="https://img.itch.zone/aW1nLzM0ODcyNDUzLmdpZg==/original/e3kHsF.gif" alt="Live WebGL2 2D Retro & Combat Shaders Animated Preview" width="630" />
  </a>
</p>

<p align="center">
  <strong><a href="https://p054007089.itch.io/2d-retro-combat-shaders-pack" target="_blank" rel="noopener">▶ Launch Live WebGL2 Playground on itch.io (Free, Zero Signup)</a></strong>
  &nbsp;&middot;&nbsp;
  <a href="https://p054007089.itch.io/2d-retro-combat-shaders-pack" target="_blank" rel="noopener">Full 20-Shader Pro Pack ($3.99)</a>
  &nbsp;&middot;&nbsp;
  <a href="https://itch.io/s/251082/complete-indie-retro-game-dev-6-pack-mega-bundle-cc0" target="_blank" rel="noopener">All 6 CC0 Packs Mega Bundle ($9.99 — Save 51%)</a>
</p>

---

## What Is Included Free in This Repository (CC0 1.0 Public Domain)

Drop these 6 production shader files straight into your Godot 4 or Unity URP 2D project — commercial games OK, zero attribution required:

| Shader | Effect | Godot 4 (`canvas_item`) | Unity URP 2D (SRP Batcher) | External Noise/LUT Needed? |
| :--- | :--- | :--- | :--- | :---: |
| **01 Hit Flash** | Crisp damage blink with full alpha preservation | `godot4/01_hit_flash.gdshader` | `unity_urp_2d/01_hit_flash.shader` | **None** |
| **02 Pixel Outline** | Sharp 1px/multi-px pixel-art sprite outline | `godot4/02_pixel_outline.gdshader` | `unity_urp_2d/02_pixel_outline.shader` | **None** |
| **03 Noise Dissolve** | Pixel-snapped 4-octave FBM procedural fire dissolve | `godot4/03_noise_dissolve.gdshader` | `unity_urp_2d/03_noise_dissolve.shader` | **None** |
| **Live WebGL2 Lab** | Real-time preview of all 20 shader algorithms + uniform sliders | [Run Free on itch.io](https://p054007089.itch.io/2d-retro-combat-shaders-pack) | [Run Free on itch.io](https://p054007089.itch.io/2d-retro-combat-shaders-pack) | **Zero Download** |

<p align="center">
  <img src="https://img.itch.zone/aW1hZ2UvNTc1MTQ2NS8zNDgyMTMxOC5wbmc=/original/nhMfqO.png" alt="Before/After Split Preview of Zero-Texture Fire Dissolve in WebGL2" width="760" />
</p>

## Why Zero-Texture Shaders?

1. **No broken texture slots**: Dissolve, Bayer 4&times;4 dithering, water ripples, and CRT curvature run on deterministic ALU math (`hash21` / `fbm` / inline matrix arrays) — no Perlin PNGs or LUTs to wire up.
2. **Modern Godot 4 syntax**: Uses `: source_color` and `: hint_range(...)` — zero deprecated Godot 3 `hint_color` or raw `SCREEN_TEXTURE` errors.
3. **Unity URP 2D SRP Batcher compliant**: Every HLSL `.shader` declares matching `Properties` and `CBUFFER_START(UnityPerMaterial)` blocks with `Universal2D` + `UniversalForward` passes.

## Quick Start

### Godot 4.x (`Sprite2D` / `AnimatedSprite2D`)
1. Copy any `.gdshader` file from `godot4/` into your project (e.g., `res://shaders/`).
2. On your `Sprite2D`, assign **Material → New ShaderMaterial → Shader** and drop in the `.gdshader`.
3. Tweak exposed uniforms (`flash_amount`, `outline_color`, `dissolve_amount`, `pixel_snap`) directly in the Inspector or via `AnimationPlayer`.

### Unity URP 2D (`SpriteRenderer`)
1. Copy any `.shader` file from `unity_urp_2d/` into `Assets/Shaders/Retro2D/`.
2. Right-click the shader → **Create → Material**, then assign it to your `SpriteRenderer`.
3. Animate exposed material properties via `MaterialPropertyBlock` or Animator without breaking SRP Batcher batching.

<p align="center">
  <img src="https://img.itch.zone/aW1hZ2UvNTc1MTQ2NS8zNDgyMTMzMC5wbmc=/original/tK20kO.png" alt="All 20 Pure-Math 2D Shaders WebGL2 Grid Overview" width="760" />
</p>

## Free Open-Core vs. Optional Full Pro Pack (CC0 1.0)

If the 3 free starter shaders help your workflow and you want all **20 combat, retro display, environment, and UI polish shaders** ready to drop in:

| Feature | This Free Repo (CC0) | [Full 20-Shader Pro Pack ($3.99)](https://p054007089.itch.io/2d-retro-combat-shaders-pack) | [Complete 6-Pack Retro GameDev Mega Bundle ($9.99 — Save 51%)](https://itch.io/s/251082/complete-indie-retro-game-dev-6-pack-mega-bundle-cc0) |
| :--- | :---: | :---: | :---: |
| Combat Shaders (`01`–`03`: Hit Flash, Outline, Fire Dissolve) | 3 (Godot 4 + Unity) | All 5 (incl. Chromatic Shockwave, Knockback Jitter) | Included |
| Retro / Display (`06`–`10`: CRT, GameBoy LCD, VHS, Bayer 4&times;4, Palette LUT) | Live Preview on itch.io | All 5 (Godot 4 + Unity) | Included |
| Environment & Magic (`11`–`15`: Water, Wind Sway, Hologram, Portal, Fire Aura) | Live Preview on itch.io | All 5 (Godot 4 + Unity) | Included |
| Status & UI Polish (`16`–`20`: Card Foil, Poison, Petrify, Stealth, Vignette) | Live Preview on itch.io | All 5 (Godot 4 + Unity) | Included |
| Offline Pro WebGL2 Lab + 3-Page Vector Uniforms Cheat Sheet PDF | Browser Demo Only | Included (`116.6 KB` ZIP, 47 files) | Included |
| **+ 5 More Full CC0 Packs** (50 Pixel UI Sets, 30 VFX, 300 SFX, 400 PSX/PBR Maps, 25 Chiptune Tracks) | — | — | **All 6 Full Packs Included** |

<p align="center">
  <img src="https://img.itch.zone/aW1hZ2UvNTc1MTQ2NS8zNDgyMTM0NS5wbmc=/original/1zZkq2.png" alt="Godot 4 and Unity URP 2D SRP Batcher Code Comparison" width="760" />
</p>

## Engine Compatibility & Verification Note

- All `.gdshader` and `.shader` files are written to **Godot 4.x `canvas_item`** and **Unity URP 2D SRP Batcher** specifications and validated by automated static syntax & CBUFFER parity checks; all 20 shader algorithms are live-verified in **WebGL2** (0 GL/console errors).
- **100% Pure Mathematical Algorithms**: Zero external textures and zero generative AI art. AI coding and documentation assistants were used during authoring.
- **License**: Released under **CC0 1.0 Universal (Public Domain)**.
