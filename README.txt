Quark Inventory Bridge 1.1.0
Minecraft 1.12.2

Installation
Back up the world, stop the server and close Minecraft. Replace previous QIB builds on the server and every client with QuarkInventoryBridge-1.12.2-1.1.0.jar. Both sides must use 1.1.0. The existing mod ID theoneinventorycompat is preserved. No config changes are needed with Quark defaults.

Quark and Ancient Warfare 2 are required. Improved Backpacks and AstikorCarts are optional. The development pack uses Quark r1.6-179, AutoRegLib 1.3-32, AW2 2.10.2, Improved Backpacks 1.5.0.0 and AstikorCarts 1.12.2-0.1.2.8.

Changes since 1.0.2
- Fixed an item loss bug during stack merging. Added full stack comparisons, quantity checks and rollback verification.
- Added Quark search to supported AW2 inventories and portable backpacks.
- Added fish and fruit farm main storage. Special planting and control slots stay excluded.
- Added server-side handling for all six portable backpack buttons.
- Added Deposit and Merge for vanilla single and double chests and AstikorCarts cargo carts.
- Kept AW2 buttons visible while carrying items. Put down the stack to use a button.
- Removed development traces and successful transfer messages. No-action hints and safety warnings remain.

Multi Hotbar compatibility
When Minecraft reports 36 selectable slots, Deposit and Merge for vanilla chests and cargo carts assume the original hotbar and top inventory row are protected. The middle and bottom rows can be deposited. This applies server-wide and does not detect individual client layouts. AW2 and backpack operations protect the original nine hotbar slots. Move valuables out of any extra hotbar rows before testing other layouts.

Build and verification
Use JDK 21, Python 3 and Bash. Place Quark-r1.6-179.jar and AutoRegLib-1.3-32.jar beside build.sh. For the cargo test add astikorcarts-1.12.2-0.1.2.8.jar or set ASTIKOR_JAR to its path. Run bash build.sh. Dependencies are not bundled. Tests use simulated Minecraft APIs and inventory data. The cargo tests load the original cart container class. Expected rejection and rollback cases print warnings. Ten suites run without the optional cart JAR and eleven with it.

The tests and API stubs in this source archive are development files only. Install only the release JAR. Verify behavior in-game with disposable items before using valuable storage.
