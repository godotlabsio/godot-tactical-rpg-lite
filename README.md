# Tactical RPG Lite Sample

Building a tactical RPG in Godot gets complicated fast once turn flow, unit actions, combat rules, and battle state start interacting.

This repo is a small, playable sample focused on keeping that core loop clean, readable, and easy to extend.

It is the public lite edition of the project: a polished single-battle slice that lets you evaluate the implementation, study the structure, and decide whether the full version is the right next step.

![Overview](docs/screenshots/overview.gif)

## In This Lite Repo

- 1 playable battle map
- 2 player units: `Knight` and `Archer`
- fixed basic attacks: melee sword and ranged bow
- player turn, enemy turn, victory, and defeat flow
- simple enemy attack-only behavior

## In The Full Version

The lite version is intentionally focused on one playable battle.

The full version goes further if you want to learn how to build beyond that sample.

It covers:

- more advanced action examples, including magic actions like Fireball
- stronger enemy AI
- a more complete game flow, including level selection and team selection
- clearer patterns for adding your own actions, rules, and content
- more explanation around how to grow the project without making a mess

## Try This Yourself

A few easy things to try:

- change attack range or damage values
- move unit spawn positions on the map
- duplicate a unit and tweak its behavior
- adjust the battle flow and see what breaks

This sample is meant to be small enough to explore without getting lost.

## Learn More

If this sample matches the kind of system you want to build:

See the full version, dev logs, and course details here: [godotlabs.com](https://www.godotlabs.com)

## Quick Start

1. Open the project in Godot `4.6`.
2. Load [project.godot](project.godot).
3. Run the project.

The game launches directly into the sample battle.

## Good First Files

- [scenes/autoloads/game_manager.gd](scenes/autoloads/game_manager.gd)
- [scenes/autoloads/battle_flow.gd](scenes/autoloads/battle_flow.gd)
- [battle/battle_session.gd](battle/battle_session.gd)
- [scenes/level_scene.gd](scenes/level_scene.gd)
- [scenes/units/enemy_units/knight_enemy_ai.gd](scenes/units/enemy_units/knight_enemy_ai.gd)
- [combat/combat_resolver.gd](combat/combat_resolver.gd)
