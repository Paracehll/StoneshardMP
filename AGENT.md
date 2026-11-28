# StoneshardMP

Co-op multiplayer for **Stoneshard**, built as a [StoneForge](https://github.com/StoneForgeTeam) mod. The host (slot 0)
and up to seven clients (slots 1-7) share one world over LiteNetLib UDP. It is a feature-by-feature port of the older GML
version (MSL); comments name the legacy function a feature answers (`scr_mp_doors_step`).

`README.md` says what the mod does and how players use it. `CHANGELOG.md` says what is finished. This file is about
changing the code.

If you are an agent starting fresh: read `MultiplayerMod.Load` end to end (it is the map of the whole mod), then one
small feature (`Features/Doors/DoorSync.cs`) and one hard one (`Features/Areas/AreaUnits.cs`), then the sections below
that match what you were asked to do.

## Non-negotiables

- **The game compiles the mod, not the csproj.** When the mod loads, StoneForge compiles every `.cs` file under the mod
  folder - usings and all, as loose source - into the running game's script context. `StoneshardMP.csproj` exists only
  so an IDE and CI can compile those same files; nothing it produces is ever loaded. So: no NuGet packages, no
  generated sources, no conditional compilation. The only assemblies available are `StoneForge.API` (the game) and
  `lib/LiteNetLib.dll`.
- **Explicit usings, C# 12, nullable on, `net10.0`, x64.** Every file lists its own `using`s.
- **A packet's bytes are a compatibility contract.** Never renumber an existing packet ID or reorder its fields without
  raising `Session.Protocol` and saying so in `CHANGELOG.md` ("Protocol 48, so every player needs this version"). Games
  with different protocols refuse each other at the handshake.
- **`mod.json`'s `version` is not edited by hand.** Releases stamp it. `CHANGELOG.md` gets the change instead.
- **Nothing player-visible ships without a `CHANGELOG.md` entry.**
- **Single-player must not change.** What the mod alters only makes sense in a session: gate it on `_session.Mode` /
  `Slot` and on `inSharedWorld()`.
- **Keep files ASCII.** The whole repository is ASCII (hyphens for dashes, straight quotes) and UTF-8 without a BOM.

## Build

Needs the **.NET 10 SDK** and `StoneForge.API.dll`, which is generated from the game's data (it can't be built from
source). Either:

```powershell
# An installed game with StoneForge:
$env:STONESHARD_DIR = 'C:\path\to\Stoneshard'
dotnet build StoneshardMP.csproj -c Release

# Without the game, the way CI does it (StoneForge's rolling main-latest):
$sdk = ./build/Get-StoneForge.ps1 -Version main
dotnet build StoneshardMP.csproj -c Release "-p:StoneForgeSdkDir=$sdk"
```

`.github/workflows/build.yml` runs the second form on every push to `main` and every pull request: a change that doesn't
compile fails there, so check locally when you can.

The only regression harness is `tests/CorpseData`: it compiles `Features/World/ItemLists.cs` into a console program and
checks item-list conversion without starting the game (`dotnet run --project tests/CorpseData`). Its entry point is
`Program.cs.txt` so the game's own compiler doesn't pick it up as mod code. Reuse that shape - `.cs.txt` for the harness,
the production file linked from the test csproj - if something else is worth testing off-line.

## Layout

```
MultiplayerMod.cs          the mod: Load builds every feature, Tick runs them, Unload clears them
MpSettings.cs              the mod's settings page (name, port, player limit, name tags, party frames)
Net/Session.cs             the star: host server, client, relay, slots, handshake, kick
Net/PacketCodec.cs         packet ID -> Read; the [id][from][to] envelope
Net/RemotePlayer.cs        another player, by slot: their state, look, profile, party info
Memory/SpanReadWrite.cs    the span reader/writer every packet goes through
Features/<Area>/           one folder per feature: <Name>.cs plus Packets/*.cs
                           namespace StoneshardMP.Features.<Area> (34 folders, not the short list README gives)
Features/Areas/            AreaOwnership, AreaUnits, GridRepair, NPC guards - the shared-place machinery
Features/Dev/              contributor-only dev tools (Ctrl+Shift+M) and the desync check
Features/Join/             joining, the host's save, world slots, the multiplayer menu flow
build/                     Get-StoneForge, Stamp-Version, Package, Release-Notes
.github/workflows/         Build (push/PR) and Release (v* tag)
tests/CorpseData/          the off-line harness
```

## How the mod fits together

**The session is a star, and the sender is not an echo.** A packet is `[type u8][from u8][to u8]` plus its body; `to` is
a slot or `Session.Everyone` (255). A client always transmits to the host, which stamps the real sender slot on it, relays
it (to everyone, or the one it's for) and handles it itself when it's addressed to everyone or to slot 0. A host's own
send goes straight to the clients. **Nothing loops back to its sender** - a feature that changes something must apply it
locally as well as send it.

**One class per feature, wired in three places.** Every feature is a `sealed` class constructed in `MultiplayerMod.Load`,
ticked in `MultiplayerMod.Tick` inside `Profiler.Measure(_context, "<name>", ...)` (order matters: ownership before the
features that read it, players after the world), and cleared in `MultiplayerMod.Unload`. Features that keep per-place
state also add a `DevSummary` line to the dev tools' feature list and their `Clear()` to the dev tools' Resync. Miss one
of those and the feature leaks state across places or sessions.

**Where players are together, one game runs the place - and it is not necessarily the host.** `AreaOwnership` gives a
shared place an owner (whoever arrived first, kept while they stay, else the earliest of the rest); everyone else is a
follower. The owner's NPCs, animals, loot, traps, corpses and rounds are the real ones; followers mirror them and send
the effects of their own actions to the owner. Outside a shared place each game just runs its own area, as single-player
does. Before writing any sync code, decide: does this belong to the area's owner, or to the world at large?

**The world at large belongs to the host.** It keeps the save (clients have none of their own: `Features/Join`), the world
seed and areas (`WorldSync`), quests, contracts, situations, the caravan, the clock and rounds. A client's character
travels up to the host's save.

**Time is shared.** One completed action is one world turn for everyone; where two or more players need turns at once,
play switches to rounds (`Features/Rounds`).

**Other players are proxies, not their characters.** `Features/Players/Player` is a mod-made game object; each game has
only its own player. Units are matched between games by object plus cell, never by instance id (`AreaUnits` gives the
owner's units sync ids).

**The game itself is hooked, not replaced.** GML scripts and object events are hooked through StoneForge (see below), so
a feature usually has two halves: hooks that notice what the game did, and packets that tell the other games.

## Shape of a feature

`Features/Doors/DoorSync.cs` is a small complete example; `PlaceableSync` and `AreaUnits` show the harder cases.

```csharp
public sealed class FooSync
{
    private const int Interval = 6;                 // frames between passes, not every frame

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;
    private int _frame;
    private string? _place;                         // what the kept state is for
    private string _others = "";                    // who else was here, to notice arrivals
    private bool _applying;                         // we're making another game's change: don't send it back

    public FooSync(ModContext context, Session session, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _inSharedWorld = inSharedWorld;
        session.On<FooPacket>(Receive);
        StoneForge.Doors.OnChanged(context, Changed);   // the game's callback, if there is one
    }

    public string DevSummary => $"...";              // one cheap line: no reads into the game

    public void Clear() { ... }
    public void Tick() { ... }
    private void Receive(RemotePlayer from, FooPacket packet) { ... }
}
```

- **Gate first.** `if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || place == null || Rooms.IsChanging)` -
  then clear, if the gate just closed, and return. Guard every read of the game's state the same way.
- **A place change means new state.** Keep the place string; when it differs, `Clear()` and start over (a new place gets a
  fresh snapshot).
- **Apply on both sides, send once.** Sending doesn't come back. When another game's packet makes you change the game,
  set `_applying` around the call so the game's own change callback doesn't send it straight back.
- **Snapshots for whoever arrives.** When the set of players in the place changes, note what you know afresh, and have
  the first player there (lowest slot) send everything (`DoorSync`'s `first`).
- **Stable keys.** `"{object name}_{floor x}_{floor y}"`, not an instance id: the same door, chest or corpse has a
  different instance id in every game.
- **Pace yourself.** `_frame % Interval`, a resend interval in ms, or send-on-change. State that goes every frame goes
  only to players in the same place.
- **Log the event, not the frame.** `_context.Log(...)` for a join, an ownership change, a skipped action, a failure -
  never per tick.

## Adding a packet

1. New file `Features/<Area>/Packets/FooPacket.cs`, same namespace as the feature. Packets live beside the feature that
   owns them: `Net/Packets/` holds only `IPacket`, `JoinCompression` (gzipped JSON for the join handshake) and the
   session's own five packets (`Welcome`, `Joined`, `Left`, `Hello`, `Rejected`).

    ```csharp
    using StoneshardMP.Memory;
    using StoneshardMP.Net.Packets;

    namespace StoneshardMP.Features.Doors;

    /// <summary>What it carries, in one sentence.</summary>
    public readonly record struct FooPacket(string Place, string Key, bool Open) : IPacket
    {
        public const byte PacketId = 75;            // 1-74 are taken: check the highest before choosing

        public byte Id => PacketId;

        public void Write(ref SpanReadWrite writer) { writer.Write(Place); writer.Write(Key); writer.Write(Open); }

        public static FooPacket Read(ref SpanReadWrite reader) => new(
            Place: reader.ReadString(),
            Key: reader.ReadString(),
            Open: reader.ReadBoolean());
    }
    ```

2. Register it in `Net/PacketCodec.cs`: a `using` for the feature's namespace and one `case` in the `Decode` switch.
   An unregistered ID throws `"Unknown packet ID"`.
3. Read and write exactly the same bytes. `Decode` throws `"Trailing packet data"` if the reader doesn't end on the last
   byte, so a field added on one side only fails every packet of that type.
4. Subscribe **once** per type: `session.On<FooPacket>(Receive)`. `Session` keeps one handler per type and throws if a
   second feature subscribes to the same packet.
5. Bump `Session.Protocol` if the wire format changed (new field, new meaning, a new packet the other side must know
   about), and note it in `CHANGELOG.md`.
6. `PacketCodec.MaxBytes` is 32 MB (a compressed world). Anything near that is a one-off transfer, not a sync packet.

## Hooking the game

The game is GML compiled into C#; StoneForge lets the mod hook its scripts and objects.

- A script must be declared hookable at the top of the file, before the namespace:

    ```csharp
    using StoneForge;

    // Why the hook exists.
    [assembly: HookScript(nameof(Scripts.scr_attack))]

    namespace StoneshardMP.Features.Combat;
    ```

  then use the typed API: `Scripts.scr_attack.Before(context, call => ...)` / `.After(...)`, with `call.Self`,
  `call.Args`, `call.Result`, and `Scripts.scr_x.CallOriginal(call)`.
- Object events go through `context.OnCode("gml_Object_<object>_<Event>_<n>", before: ..., after: ...)`.
- **A `before` hook returning `true` skips the original code** - that is how a feature blocks an action (`NpcDoorGuard`,
  `SleepSync.Refused`); `false` lets it run.
- The rest of the game side: `Game.CallScript(name, self, args...)`, `Game.CallBuiltin(...)`, `Gm.*`, `Instances.*`,
  `Rooms.*`, `Units.*`, `Turns.*`, `DsMap`, `GmArray`, `Instance`, `GameObjectId`, `Scripts`.
- These names and field names are reverse-engineered from the game. When one is wrong the game can stop mid-play, so:
  wrap risky game calls in `try`/`catch` and log, treat a missing instance as normal (`IsNone`, `Exists`), and prefer
  copying the game's own data (`DsMap`/`GmArray`) over holding onto instances across places.
- `GmArray` and `DsMap` are disposable: `using`.
- A feature that needs its own game object subclasses `GameObject` and adds it with `context.Objects.Add(...)`
  (`Features/Players/Player.cs`).
- Never do work that changes rooms or starts a save inside a network handler: set a flag and do it from `Tick`
  (`JoinManager` says so explicitly).

## Style

- 4 spaces, Allman braces, file-scoped namespaces, one type per file, `_camelCase` fields, `sealed` classes,
  `required` on hook objects, `readonly record struct` for packets, and `?:` / pattern matching / tuples freely.
- **Every file opens with a `//` comment** saying what it is, what the game does that makes this necessary, and which
  issue or bug taught it (`#69`). These are prose, in the game's register, and they are the memory of the project: match
  their voice and keep the legacy function names. They explain *why*, never *what the diff did*.
- Comments inside methods explain a non-obvious call ("as the game does", "not sent back: ours"); parenthetical asides
  are normal.
- Player-facing text is short and in the game's tone ("Only X can sleep - you'll sleep when they do.").
- Follow the neighbours rather than inventing a pattern: a new feature should look like the two nearest ones.

## Changelog, commits, releases

- Add a `## Unreleased` section at the top of `CHANGELOG.md` (the last release's section is currently first) and one
  bullet per change, in the player's words: what was wrong, what it does now, and the issue (`#76`). Bold "**Fixed:**" /
  "**Changed:**" prefixes for fixes and behaviour changes. A protocol change says so and that every player needs the new
  version.
- Commit subject: a sentence about the change, issue refs in parentheses - `Leave the village boards' offers to the
  host's day (#76)`. Body: two to four sentences on the cause and the mechanism, the way existing commits do. Version
  commits are just `StoneshardMP 0.6.0`.
- Release: tag and push (`git tag v0.7.0`, `git push origin v0.7.0`). The Release workflow stamps the version from the
  tag, builds against the StoneForge release `mod.json` names, packages, publishes, and commits the version to `main`.
  Don't stamp or tag unless asked. Local packaging: `build/Stamp-Version.ps1 -Version 0.7.0` then
  `build/Package.ps1 -Version 0.7.0`.
- `.gitattributes` is deliberately absent: git holds LF and checks out CRLF (`core.autocrlf`).

## Trying it in game

- Two copies of the game on one PC: put `steam_appid.txt` containing `625960` in the game folder and start it twice.
- **Dev tools** (Ctrl+Shift+M) are for contributors only - `mod.json`'s `contributors`, StoneForge's `IsContributor` -
  and are the main way to see what sync is doing: Session, Area, Inspect, Net, Desync, Log, Tools tabs, each with Copy.
  Net has a simulated delay (set it on both games for both ways); Tools has Resync area, the debug dump (Ctrl+Shift+D),
  teleport and pass-a-turn; Desync compares this game's units with the others here.
- Ctrl+Shift+P is StoneForge's profiler - a feature that shows up in `Profiler.Measure` appears there.
- `Features/Players/PlayerManager` has a mirror test on Ctrl+Shift+G (your own player copied two cells to the right) for
  trying things with one game.
- Saves live in `%LOCALAPPDATA%\StoneShard\characters_v1\<character>\<save>`; StoneForge backs each one up before it is
  overwritten, and after a mod error it keeps the save being played.

## Pitfalls

| Symptom | Cause |
| --- | --- |
| The mod doesn't load, exception in `Load` | a second `Session.On<T>` for one type |
| `"Unknown packet ID"` in the log | packet not added to `PacketCodec.Decode` |
| `"Trailing packet data"` | `Write` and `Read` disagree |
| A change applies twice, or echoes forever | applied locally *and* through a hook that sends it back - wrap the apply in `_applying` / compare with what's known |
| Units, doors or loot that "don't exist" | matched by instance id instead of object + cell |
| State from the last place leaks in | missing `Clear()`, or a place change not detected |
| The host's world is right, a client's is stale | the feature reads its own game instead of the owner's, or the host is assumed to be the owner |
| Works alone, not together | the gate ignores `inSharedWorld()` / `Rooms.IsChanging` |
| The game freezes or stops on an action | an unguarded call into the game from a hook or handler, or a room change driven from a packet |
| Bandwidth or stutter | per-frame sends, or a snapshot sent to everyone instead of to the place's players |
