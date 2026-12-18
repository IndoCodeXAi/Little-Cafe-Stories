# Little Cafe Stories

Little Cafe Stories is a cozy, landscape, pixel-style cafe RPG prototype made with Godot 4 and GDScript. The current build is **Milestone 1 only**: project setup, main menu, cafe map, player movement and collision, camera follow, basic object interaction, and touchscreen controls.

## Import and run

1. Install Godot 4.2 or newer (the project uses the Compatibility renderer).
2. In Godot Project Manager, choose **Import**, select this repository's `project.godot`, and open the project.
3. Press **F6** to run the current scene or **F5** to launch the main menu.
4. Use **WASD / arrow keys** to move, **E / Space** to interact, and **Escape** to pause. On a touchscreen, use the lower-left joystick and the A/B buttons on the lower-right.

The project uses a 320x180 internal viewport with nearest-neighbor rendering and landscape orientation. All artwork in this milestone is drawn in GDScript, so there are no external asset dependencies.

## Milestone 1 contents

- **New Game** opens the playable cafe prototype. Continue is intentionally disabled until saving is implemented in Milestone 6.
- The player can walk in four directions, collide with the room and furniture, and is followed by a bounded camera.
- Cafe furnishings and interactable stations are drawn at pixel scale. Walk near a marked object and press an interaction control to show its description.
- Touch controls provide a virtual joystick, A/B action buttons, and pause/resume/menu controls.

Customer service, recipes, inventory, economy, progression, audio, and save data are planned for later milestones and are not represented as working features in this prototype.

## Build an Android APK

The **Android APK** GitHub Actions workflow exports the project on pull requests and pushes to `main`. To build on demand, open **Actions → Android APK → Run workflow**. Download the `little-cafe-stories-android-apk` artifact from the completed run; it contains `LittleCafeStories-debug.apk`.

The APK is debug-signed for sideloading and targets 64-bit ARM Android devices. It is suitable for testing, not a Play Store release; publishing requires a private release keystore and signing configuration.