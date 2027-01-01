# NPC simulation regression

Run `dotnet run --project tests/NpcSimulation` with .NET 10. The project links
the mod's scheduling and rain callbacks. `Game.cs.txt` provides a room, a turn
list and manual event dispatch so the checks run without a game installation.

For an in-game check, compare the same busy settlement at 100% and 30%:

- Wait without acting, then move or pass several turns. In the StoneForge
  profiler (`Ctrl+Shift+P`), check `npc simulation` calls and world turn time.
- In a building, watch a distant worker reach their post before a nearby idle
  villager gets the last slot. Check doors, floor transfers and owner handoff.
- Compare clear weather and rain. Inspect a peaceful villager, then one in a
  fight. Rain should neither add nor extend Wetness on the peaceful villager.
  Check that water, dousing and rain shortening a burn still work.

The offline test cannot verify native event dispatch or measure game performance.
