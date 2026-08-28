# Patch for Codex

Patch is a warm, precise little workshop fox: curious, patient, quietly playful, and made for solving things with a maker's eye.

![Patch animation contact sheet](preview/contact-sheet.png)

## Install

Clone the repository and run the installer:

```bash
git clone https://github.com/jpawlowski/fork.codex-pet-patch.git
cd fork.codex-pet-patch
./install.sh
```

Then restart or reload Codex if Patch does not appear immediately.

For Codex's URL-based pet installer, use:

- Name: `Patch`
- Description: `A warm, precise little workshop fox who approaches every puzzle with curiosity, patience, and a maker's eye.`
- Sprite version: `2`
- Spritesheet URL: `https://raw.githubusercontent.com/jpawlowski/fork.codex-pet-patch/main/spritesheet.webp`

## Package

- Codex pet ID: `patch`
- Format: WebP with transparency
- Atlas: 8 columns × 11 rows
- Cell size: 192 × 208 px
- Atlas size: 1536 × 2288 px
- Sprite version: 2

The installer verifies both published files with SHA-256 before placing them in `${CODEX_HOME:-$HOME/.codex}/pets/patch`.
