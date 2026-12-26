# StoneshardMP - Complete Architecture Documentation

> ⚠️ **IMPORTANT**: All scripts and API-related code are located in the **`script-no-modifiy`** branch (read-only). **DO NOT MODIFY** the contents of this branch.

---

## Project Overview

**StoneshardMP** is a cooperative multiplayer mod for the game Stoneshard, built on the **StoneForge** modding framework using **LiteNetLib** for networking, supporting up to 8 players in a single world.

- **Mod ID**: `stoneshardmp`
- **Version**: 0.7.0
- **Target Framework**: .NET 10.0 (x64)
- **Compilation Mode**: Just-in-time compilation at game startup (trusted mod)

---

## Overall Architecture Diagram

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                         StoneshardMP Architecture Layers                     │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  ┌──────────────────┐    ┌──────────────────┐    ┌──────────────────┐      │
│  │   Game Scripts   │    │   StoneForge.API │    │    Net Layer     │      │
│  │  (GML/CS Scripts)│◄───│   (Core API)     │◄───│  (LiteNetLib)    │      │
│  └──────────────────┘    └──────────────────┘    └──────────────────┘      │
│         ▲                        ▲                        ▲                 │
│         │                        │                        │                 │
│  ┌──────┴──────┐         ┌────────┴────────┐      ┌────────┴────────┐      │
│  │  Features   │         │   Mod Entry     │      │   Packets       │      │
│  │  (Modules)  │◄────────│  (MultiplayerMod)│─────►│   (Serialization)│     │
│  └─────────────┘         └─────────────────┘      └─────────────────┘      │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## Core Directory Structure

```
StoneshardMP/
├── 📁 Features/              # Feature Module Layer (32 independent features)
│   ├── Areas/                # Area Management
│   ├── Combat/               # Combat Sync
│   ├── Players/              # Player Management
│   ├── Party/                # Party Frames/State
│   ├── Clock/                # World Clock
│   ├── Rounds/               # Turn-based Sync
│   ├── Quests/               # Quest Sync
│   ├── World/                # World Sync
│   ├── Loot/                 # Loot Sync
│   ├── Chests/               # Chest/Container Sync
│   ├── Doors/                # Door State Sync
│   ├── Death/                # Death Handling
│   ├── Join/                 # Join/Session Management
│   ├── Menu/                 # Multiplayer Menu UI
│   ├── Caravan/              # Caravan Sync
│   ├── Trade/                # Trade Sync
│   ├── Contracts/            # Contract Sync
│   ├── Effects/              # Effect Sync
│   ├── Bombs/                # Bomb Sync
│   ├── Corpses/              # Corpse Sync
│   ├── Placeables/           # Placeable Items
│   ├── GroundEffects/        # Ground Effects
│   ├── Summons/              # Summon Sync
│   ├── Recipes/              # Recipe Sharing
│   ├── Map/                  # Map Fog/Markers
│   ├── Music/                # Music/Battle Music
│   ├── Talk/                 # Dialogue Sync
│   ├── Crimes/               # Crime Records
│   ├── Breakables/           # Breakable Objects
│   ├── Traps/                # Trap Sync
│   ├── Gathering/            # Gathering Sync
│   ├── Dev/                  # Developer Tools
│   └── Saves/                # Save Naming
│
├── 📁 GameScript/            # Game Script Layer (GML → C# Port)
│   ├── GlobalScripts/        # Global Scripts (23 categories)
│   │   ├── Attributes/       # Attribute System
│   │   ├── Audio/            # Audio
│   │   ├── Combat/           # Combat Logic
│   │   ├── Data/             # Data Management
│   │   ├── Dialogue/         # Dialogue System
│   │   ├── Dungeons/         # Dungeons
│   │   ├── Enemies/          # Enemy AI
│   │   ├── Input/            # Input Handling
│   │   ├── Inventory_Items/  # Inventory/Items
│   │   ├── Localization/     # Localization
│   │   ├── Mod/              # Mod Extensions (GML files)
│   │   ├── NPCs/             # NPC Logic
│   │   ├── Pathfinding/      # Pathfinding
│   │   ├── Player/           # Player Logic
│   │   ├── Quests/           # Quest Logic
│   │   ├── Rendering/        # Rendering
│   │   ├── Saving/           # Saving
│   │   ├── Skills/           # Skill System
│   │   ├── StatusEffects/    # Status Effects
│   │   ├── UI/               # UI System
│   │   ├── Utilities/        # Utility Functions
│   │   └── WorldMap/         # World Map
│   ├── Objects/              # Object Scripts (19 categories)
│   └── Rooms/                # Scene/Room Scripts (8 regions)
│
├── 📁 StoneForge.API/        # StoneForge Core API Definitions (15 major categories)
│   ├── Buffs/                # Buff/Debuff System
│   ├── Characters/           # Character System
│   ├── Combat/               # Combat API
│   ├── Dialogue/             # Dialogue API
│   ├── Fx/                   # Effects API
│   ├── Game/                 # Game Core API
│   │   └── Typed/            # Strongly-typed Game API
│   ├── GameObjects/          # Game Objects API
│   ├── Items/                # Items API
│   ├── Localization/         # Localization API
│   ├── Menus/                # Menus API
│   ├── Mods/                 # Mods API
│   │   ├── Security/         # Security/Permissions
│   │   └── Settings/         # Settings API
│   ├── Native/               # Native Interop
│   ├── Skills/               # Skills API
│   ├── UI/                   # UI API
│   │   ├── Controls/         # Controls
│   │   ├── Drawing/          # Drawing
│   │   ├── Elements/         # Elements
│   │   ├── Input/            # UI Input
│   │   └── Window/           # Window
│   └── World/                # World API
│
├── 📁 Net/                   # Network Layer
│   ├── Session.cs            # Session Management (Core)
│   ├── PacketCodec.cs        # Packet Encoding/Decoding
│   ├── NetStats.cs           # Network Statistics
│   ├── PlayerLight/Profile/State.cs  # Player Network State
│   ├── RemotePlayer.cs       # Remote Player Proxy
│   ├── PartyInfo.cs          # Party Information
│   ├── Packets/              # Packet Definitions
│   │   ├── IPacket.cs        # Packet Interface
│   │   ├── JoinCompression.cs # Join Compression
│   │   └── Session/          # Session Packets
│   │       ├── HelloPacket.cs
│   │       ├── JoinedPacket.cs
│   │       ├── LeftPacket.cs
│   │       ├── RejectedPacket.cs
│   │       └── WelcomePacket.cs
│   └── Steam/                # Steam Integration
│       ├── SteamApi.cs       # Steamworks API Wrapper
│       ├── SteamLink.cs      # Steam Connection
│       ├── SteamTunnel.cs    # Steam Tunnel
│       ├── SteamCallback.cs  # Callback Handling
│       └── FriendLobby.cs    # Friend Lobby
│
├── 📁 Memory/                # Memory Operations
│   └── SpanReadWrite.cs      # Span Read/Write Utility
│
├── 📁 Localization/          # Localization Resources
│   ├── en-US.json            # English
│   └── zh-CN.json            # Simplified Chinese
│
├── 📁 lib/                   # Native Libraries
│   ├── LiteNetLib.dll        # Network Library
│   ├── LiteNetLib.xml        # Documentation
│   └── LICENSE-LiteNetLib.txt
│
├── 📁 build/                 # Build Output
├── 📁 bin/                   # Compilation Output
├── 📁 obj/                   # Intermediate Files
├── 📁 tests/                 # Tests
│
├── 📄 MultiplayerMod.cs      # Mod Main Entry Point
├── 📄 MpSettings.cs          # Mod Settings
├── 📄 StoneshardMP.csproj    # Project File
├── 📄 mod.json               # Mod Manifest
├── 📄 README.md              # Documentation
└── 📄 CHANGELOG.md           # Changelog
```

---

## Core Architecture Details

### 1. Mod Entry Point - `MultiplayerMod.cs`

Implements `IStoneMod` and `ITickable`, serving as the **lifecycle manager** for the entire mod:

```csharp
public sealed class MultiplayerMod : IStoneMod, ITickable
{
    // Core system initialization order:
    // 1. Session (Network Session)
    // 2. PlayerManager (Player Management)
    // 3. PartyFrames (Party UI)
    // 4. AreaOwnership (Area Ownership)
    // 5. AreaUnits (Area Unit Sync)
    // 6. CombatFeature (Combat Sync)
    // 7. TurnRounds/TurnTime (Turn-based)
    // 8. WorldClock (World Clock)
    // 9. JoinManager (Join Management)
    // 10. WorldSync (World Sync)
    // 11. QuestSync/ContractSync (Quests/Contracts)
    // ... 40+ feature systems total
    
    public void Load(ModContext context) { /* Initialize all systems */ }
    public void Unload() { /* Cleanup all systems */ }
    public void Tick(double deltaTime) { /* Update all systems per frame */ }
}
```

**Key Design Patterns**:
- **Dependency Injection**: Obtain `Log`, `Settings`, `Localization`, `UI`, `Manifest` services via `ModContext`
- **Feature Decoupling**: Each feature is an independent class communicating via interfaces/delegates
- **Ownership Model**: `AreaOwnership` determines area owner; others are followers

---

### 2. Feature Module Architecture - `Features/`

Each feature follows a unified pattern:

```
Features/<FeatureName>/
├── <FeatureName>.cs          # Main Logic Class
├── <FeatureName>Sync.cs      # Sync Logic (where applicable)
└── Packets/                  # Feature-specific Packets
    ├── <Action>Packet.cs
    └── ...
```

**Core Feature Categories**:

| Category | Function | Key Classes |
|----------|----------|-------------|
| **Network Core** | Session, Player Sync | `Session`, `PlayerManager`, `JoinManager` |
| **Area Management** | Ownership, Unit Sync | `AreaOwnership`, `AreaUnits`, `GridRepair` |
| **Combat System** | Turn-based, Combat Sync | `CombatFeature`, `TurnRounds`, `TurnTime`, `WorldClock` |
| **World Sync** | World State, Fog, Markers | `WorldSync`, `MapFogSync`, `MapMarkerSync` |
| **Items/Containers** | Loot, Chests, Traps | `LootSync`, `ChestSync`, `TrapSync`, `PlacedTrapSync` |
| **Quests/Progress** | Quests, Contracts, Situations | `QuestSync`, `ContractSync`, `SituationSync` |
| **Player Interaction** | Party, Follow, Trade | `PartyFrames`, `Follow`, `MerchantSync`, `Trade` |
| **Environment Sync** | Doors, Corpses, Effects | `DoorSync`, `CorpseSync`, `GroundEffectSync`, `BombSync` |
| **UI/Menus** | Multiplayer Menu, Settings | `MultiplayerMenu`, `SettingsMenuIntegration` |

---

### 3. Game Script Layer - `GameScript/`

**Purpose**: Port original game GML scripts to C# for mod to call internal game logic.

```
GameScript/
├── GlobalScripts/   # Global Functions/Systems (23 categories)
├── Objects/         # Object Behavior Scripts (19 categories)
└── Rooms/           # Scene Scripts (8 regions: Brynn, Dungeons, Mannshire, Menus, Osbrook_Oaken, OtherTowns, Story, Wilderness, Tests)
```

**Mod Subdirectory** (`GameScript/GlobalScripts/Mod/`) contains **30+ `.gml` files** defining mod-extended internal game functions:
- `scr_stonemod_*` - StoneMod Core Extensions
- `scr_mod_*` - Mod Feature Extensions
- `scr_msl_*` - MSL (Original GML Version) Migration Scripts
- `gml_GlobalScript_*` - Global Script Wrappers

---

### 4. StoneForge API Definitions - `StoneForge.API/`

**Defines game APIs callable by mods**, 15 major categories:

| API Category | Purpose |
|--------------|---------|
| `Game` / `Game.Typed` | Game Core State, Runtime Control |
| `Characters` | Character Attributes, Equipment, State |
| `Combat` | Combat Calculation, Damage, Turns |
| `Items` / `GameObjects` | Item Definitions, Object Manipulation |
| `Skills` / `Buffs` | Skill System, Buffs/Debuffs |
| `Dialogue` / `Quests` | Dialogue Trees, Quest System |
| `World` | World Map, Areas, Weather |
| `UI` / `Menus` | Interface Rendering, Menu Systems |
| `Mods` / `Mods.Security` / `Mods.Settings` | Mod Management, Permissions, Settings |
| `Native` | Unmanaged Code Interop |
| `Fx` | Particle/Visual Effects |
| `Localization` | Multi-language Support |

---

### 5. Network Layer - `Net/`

**Core Components**:

| File | Responsibility |
|------|----------------|
| `Session.cs` | Session Lifecycle, Connection Management, Packet Dispatch, Steam P2P Integration |
| `PacketCodec.cs` | Packet Serialization/Deserialization, Compression |
| `NetStats.cs` | Latency, Bandwidth, Packet Statistics |
| `PlayerLight/Profile/State.cs` | Player Network State Data Structures |
| `RemotePlayer.cs` | Remote Player Proxy |

**Packet Architecture**:
- Base Interface: `IPacket` (contains `PacketId`, serialization methods)
- Session Packets: `Hello`, `Welcome`, `Joined`, `Left`, `Rejected`
- Feature Packets: Defined in respective `Features/*/Packets/` directories

**Steam Integration** (`Net/Steam/`):
- `SteamApi.cs` - Steamworks API Wrapper
- `SteamLink.cs` - P2P Connection Establishment
- `SteamTunnel.cs` - Reliable Transport Channel
- `FriendLobby.cs` - Friend Lobby Invitations

---

### 6. Localization - `Localization/`

```
Localization/
├── en-US.json   # English (Base Language)
└── zh-CN.json   # Simplified Chinese
```

**Usage**:
```csharp
// Obtain from ModContext
context.Localization["key"];

// Settings Integration
var settings = new MpSettings(context.Settings, context.Localization);
```

---

### 7. Memory Operations - `Memory/`

```
Memory/
└── SpanReadWrite.cs   # High-performance Span<byte> Read/Write for Packet Serialization
```

---

## Data Flow

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│  Player     │────►│  Feature    │────►│  Packet     │────►│  LiteNetLib │
│  Input      │     │  Modules    │     │  Encoding   │     │  / Steam    │
│  (KB/Mouse) │     │  (Features) │     │(PacketCodec)│     │             │
└─────────────┘     └─────────────┘     └─────────────┘     └─────────────┘
                           ▲                    │                    │
                           │                    ▼                    ▼
                    ┌─────────────┐     ┌─────────────┐     ┌─────────────┐
                    │ Game Script │     │  Packet     │     │  Remote     │
                    │  Layer      │◄────│  Decoding   │◄────│  Receive    │
                    │(GameScript) │     │(PacketCodec)│     │  (Session)  │
                    └─────────────┘     └─────────────┘     └─────────────┘
                           │
                           ▼
                    ┌─────────────┐
                    │ StoneForge  │
                    │    API      │
                    └─────────────┘
```

---

## Development Workflow

### Branch Strategy

| Branch | Purpose | Read/Write |
|--------|---------|------------|
| `clean` / `main` | Main Development Branch | Read/Write |
| `script-no-modifiy` | **Script/API Reference Branch** | **Read-Only** ⚠️ |
| `feat-*` / `fix-*` | Feature/Fix Branches | Read/Write |

### How to Use `script-no-modifiy` Branch

```bash
# 1. View Script/API Implementation (Read-Only)
git checkout script-no-modifiy

# 2. Browse Target Code
# Example: GameScript/GlobalScripts/Mod/*.gml
# Example: StoneForge.API/**/*.cs

# 3. Return to Working Branch for Development
git checkout clean  # Or your feature branch

# 4. Create New Files or Copy Required Code in Working Branch
# REMEMBER: Do NOT commit any changes to script-no-modifiy branch
```

### Adding New Features Workflow

1. **Create new feature directory in `Features/`**
2. **Define Packets** (`Features/NewFeature/Packets/`)
3. **Implement Sync Logic** (`NewFeatureSync.cs`)
4. **Register Initialization in `MultiplayerMod.Load()`**
5. **Add to Update Loop in `MultiplayerMod.Tick()`**
6. **Add Cleanup Logic in `MultiplayerMod.Unload()`**

---

## Build & Deployment

```xml
<!-- StoneshardMP.csproj Key Settings -->
<TargetFramework>net10.0</TargetFramework>
<ImplicitUsings>disable</ImplicitUsings>  <!-- Game compiler requires explicit using -->
<Nullable>enable</Nullable>
<LangVersion>12</LangVersion>
<PlatformTarget>x64</PlatformTarget>

<!-- References -->
<Reference Include="StoneForge.API">  <!-- From StoneForge SDK -->
<Reference Include="LiteNetLib">      <!-- From lib/ -->
```

**Note**: Project **does not produce DLL**; game compiles `.cs` files at runtime. `bin/` and `obj/` are ignored.

---

## Key Design Principles

1. **Single Responsibility**: Each `Feature` handles only one game system
2. **Ownership Model**: Area owner has authoritative sync; followers receive and apply
3. **Event-Driven**: `Session` dispatches packets; feature modules subscribe and handle
4. **Frame Sync**: `Tick(deltaTime)` uniformly advances all systems
5. **Zero GC Pressure**: Use `Span<byte>`, object pooling, struct optimization
6. **Testability**: Core logic decoupled from Network/Game APIs

---

## Debugging & Developer Tools

- **Developer Tools Panel**: `Ctrl+Shift+M` (Requires being in `mod.json` `contributors` list)
- **Performance Profiler**: `Ctrl+Shift+P` (StoneForge Built-in)
- **Network Statistics**: `NetStats.cs` Real-time Display
- **Packet Logging**: `Session.cs` Can Enable Packet Logs

---

## References

- **GitHub**: https://github.com/StoneForgeTeam/StoneshardMP
- **StoneForge SDK**: Game Install Directory `dotnet/` Folder
- **LiteNetLib**: `lib/LiteNetLib.dll` (MIT License)

---

*Document Version: 0.7.0 | Last Updated: 2026-12-13 | Branch: clean*