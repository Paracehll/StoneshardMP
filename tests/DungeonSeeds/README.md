# Dungeon floor-seed merge regression

Run with the installed StoneForge SDK:

```powershell
$env:STONESHARD_DIR = 'C:\path\to\Stoneshard'
dotnet run --project tests/DungeonSeeds
```

Tests the production per-floor seed merge (`SharedWorld.MergeFloorSeeds`) without starting the game:
inside a live dungeon floor, the copy's floor seeds are taken for the floors we have none of
(a cleared `-4` counts as none), and ours are kept where we have one. Test source uses `.cs.txt`
so the game does not compile a test program as part of the mod.
