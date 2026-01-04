# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Godot 4.5 voxel adventure game project using the GL Compatibility renderer.

## Development Commands

### Running the Project
- Open the project in Godot Editor and press F5, or use:
  ```bash
  godot --path . --editor  # Open in editor
  godot --path .          # Run the game directly
  ```

### Project Structure
- `project.godot` - Main project configuration
- `.godot/` - Godot's internal files (auto-generated, don't edit)
- Scene files (`.tscn`) - Godot scenes in text format
- Script files (`.gd`) - GDScript code files
- Asset files - Models, textures, audio, etc.

## Godot-Specific Guidelines

### GDScript Conventions
- Use `snake_case` for variables, functions, and file names
- Use `PascalCase` for class names
- Signals are typically named with past tense (e.g., `player_died`)
- Use `_ready()` for initialization, `_process(delta)` for per-frame logic
- Use `_physics_process(delta)` for physics-related updates

### Scene Organization
- Scenes should be self-contained where possible
- Use node composition over inheritance when practical
- Main game logic typically lives in scene root node scripts
- Keep scene trees shallow when possible for performance

### Voxel Game Considerations
- Voxel chunk generation should be handled asynchronously to avoid frame drops
- Use spatial hashing or octrees for efficient voxel queries
- Consider using ArrayMesh or SurfaceTool for dynamic voxel mesh generation
- Implement chunk loading/unloading based on player position

### Performance
- Use object pooling for frequently instantiated objects
- Profile with Godot's built-in profiler (Debug > Profiler)
- Be mindful of `_process()` vs `_physics_process()` usage
- Use groups and collision layers efficiently

## Resource Management
- Use `@export` to expose properties in the editor
- Use `preload()` for resources needed at script load time
- Use `load()` for runtime resource loading
- Autoload (singleton) scripts go in project settings

## Testing
- Use Godot's built-in scene testing (F6 to run current scene)
- Use the GUT (Godot Unit Test) addon if unit testing is needed
- Test in both editor and standalone builds as behavior can differ
