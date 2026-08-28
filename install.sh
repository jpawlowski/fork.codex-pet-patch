#!/usr/bin/env bash
set -euo pipefail

patch_repository="jpawlowski/fork.codex-pet-patch"
patch_ref="${PATCH_SOURCE_REF:-main}"
patch_base_url="https://raw.githubusercontent.com/${patch_repository}/${patch_ref}"
patch_spritesheet_sha256="000a66182d001764bdc0d8e709bbea783f861c84b4d1ecee4cc1efce041c873d"
patch_metadata_sha256="f27d7fb058c01975b3b8423ad672316acb65e0f79afb8927bf4347ec21812a5a"
patch_codex_root="${CODEX_HOME:-${HOME}/.codex}"
patch_pet_dir="${patch_codex_root}/pets/patch"
patch_tmp_dir="$(mktemp -d)"

cleanup() {
  rm -rf "${patch_tmp_dir}"
}
trap cleanup EXIT

curl --fail --silent --show-error --proto '=https' \
  "${patch_base_url}/spritesheet.webp" \
  --output "${patch_tmp_dir}/spritesheet.webp"
curl --fail --silent --show-error --proto '=https' \
  "${patch_base_url}/pet.json" \
  --output "${patch_tmp_dir}/pet.json"

printf '%s  %s\n' "${patch_spritesheet_sha256}" "${patch_tmp_dir}/spritesheet.webp" | shasum -a 256 -c -
printf '%s  %s\n' "${patch_metadata_sha256}" "${patch_tmp_dir}/pet.json" | shasum -a 256 -c -

mkdir -p "${patch_pet_dir}"
cp "${patch_tmp_dir}/spritesheet.webp" "${patch_pet_dir}/.spritesheet.webp.tmp"
cp "${patch_tmp_dir}/pet.json" "${patch_pet_dir}/.pet.json.tmp"
mv "${patch_pet_dir}/.spritesheet.webp.tmp" "${patch_pet_dir}/spritesheet.webp"
mv "${patch_pet_dir}/.pet.json.tmp" "${patch_pet_dir}/pet.json"

printf 'Patch installed in %s\n' "${patch_pet_dir}"
