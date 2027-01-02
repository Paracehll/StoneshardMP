# Container and caravan storage synchronization

From the repository root with the .NET 10 SDK:

```sh
dotnet run -c Release --project tests/ChestSync -- --bench
```

The harness links the production snapshot, acknowledgement, merge, storage scheduling,
compression and `ChestPacket` code. Integer handles stand in for game slots. It runs
without StoneForge or a game save. `--bench` times only the in-memory host merge for
100 batches of 64 moves among 128 items, using the original `w`/`j` format.

## Synchronization rules

- Ordinary chests exchange cell changes while open and a stamped snapshot on close.
  Their first roll and the optional container mutex still use the existing handlers.
- The host owns the four caravan tabs across rooms. The client waits for all four
  responses before opening storage. Closed tabs retain only the newest compressed
  snapshot, applied before the game loads the tab. Access through a trader uses the
  same session. Personal chests remain separate.
- A tab or fire sends its edits to the host with a sequence number. The host reads
  its live window or the saved list, merges the edits, and sends the acknowledgement
  before the authoritative snapshot. An optional `m` on a put identifies the source
  cell of the same slot in this batch. Both ends must support it to cancel a stale
  move; an independent deposit of an identical item has no such link.
- Direct host writes to storage trigger a scan on the next storage tick. The host
  also audits closed lists once per second, with a full refresh on player count
  changes and every 15 seconds. A targeted reply never advances the broadcast cache.

## Game checks requiring two players

1. Open a previously untouched chest together. Take the same item under simulated
   latency, then close and reopen. Check the combined item count and multi-cell grid.
2. Use the same tab from camp and a trader. Move an item as the other player takes
   it, then swap tabs before the acknowledgement. Check the final cells, both
   backpacks and the contents after reopening. Repeat with a full tab and autosort.
3. Spend gold and consume fodder with the storage closed. Switch rooms while the
   other player edits a tab. Reopen it and compare the stacks on both machines.
4. Cook with the same ingredients concurrently. A denied cook should leave no
   extra dish. Test a normal deposit separately to verify the no-room return path.
5. With the mutex enabled, check that a held tab blocks all other tabs and that
   closing or disconnecting releases the lock.
