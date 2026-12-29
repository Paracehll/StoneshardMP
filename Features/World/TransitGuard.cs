using System;
using StoneForge;
using StoneshardMP.Net;

namespace StoneshardMP.Features.World;

// Where an arrival lands is the game's to say, from two keys its room changes set: global.position_tag (a door's
// transit, the jail teleport, the dungeon stairs, a caravan ride - o_abstract_player's creation teleports whoever
// arrives to the first o_position_starter wearing that tag) and the character's localX/localY (the world map's tile
// transition; the same creation applies them as where to stand). Both are set around the room change that spends
// them - and when that change is refused, they're set all the same. The game refuses a room change while another is
// still under way (scr_smoothRoomChange returns -4, no changer made), and its callers don't check: the door's
// o_transitions_door Alarm_7 sets global.position_tag from its own tag on the very line after the call it just
// refused, the jail teleport, the stairs and the caravan ride set theirs before calling, the tile transition sets
// localX/localY before calling. So the key sits there with no room change ever to spend it, until an arrival that
// sets none of its own comes - a tile transition, waking up, a respawn - and spends the stale one: the player put at
// whichever starter matched it (a building door's, most visibly) or at the transition's tile.
// In single player a refusal is rare (the player is locked while their own transit runs); in a shared world the
// change under way is often another player's - a caravan moved, a sleep, a fast travel - and ours gets refused on
// top of it. That is the report: an NPC (or another player) moved over, then our own map transfer put us somewhere
// we hadn't aimed at.
// So, while the world is shared: a door transit's write is undone the moment its event is done (the event's code is
// hooked directly, so the tag never outlives the frame); the set-before callers and the tile transition's
// localX/localY are caught on the tick that follows the refusal - with no arrival of ours in between, which would
// have spent the keys honestly. (An arrival the very same frame as the refusal can still spend a set-before key
// before we look: best effort, and said in the log when it fires.)
public sealed class TransitGuard
{
    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;

    // A room change refused since the last tick, and global.position_tag as it stood then (a key written before the
    // refused call is already in it; the door's, written after it, is undone in its event).
    private bool _dropped;
    private GmValue _tagAtDrop;
    // Inside o_transitions_door's Alarm_7 (its children's - the tile transitions, the dungeon stairs - run the same
    // code), and the call refused there was its own: its last line's tag write is to be undone.
    private bool _inDoorAlarm, _doorDropped;
    // What we saw last tick: the tag, the character's localX/localY, our player. A player we hadn't seen (or a new
    // one) is an arrival: whatever the keys became, it spent them - not ours to put back.
    private GmValue _lastTag, _lastX, _lastY;
    private Instance _lastPlayer;
    private bool _seen;

    public TransitGuard(ModContext context, Session session, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _inSharedWorld = inSharedWorld;
        // (HostLobby declares scr_smoothRoomChange hookable - the attribute is once per script. The mod's own room
        // changes (Rooms) refuse themselves when one is under way, so a -4 here is a game caller being refused.)
        Scripts.scr_smoothRoomChange.After(context, call =>
        {
            if (!Watch || _dropped || !(call.Result.Kind == GmKind.Real && call.Result.AsReal == -4))
                return;
            _dropped = true;
            _tagAtDrop = Game.Global["position_tag"];
            _doorDropped = _inDoorAlarm;
        });
        // The door transit's event, done: its last line wrote its tag into global.position_tag whether its room
        // change happened or not.
        context.OnCode("gml_Object_o_transitions_door_Alarm_7",
            before: (_, _) =>
            {
                _inDoorAlarm = true;
                return false;
            },
            after: (_, _) =>
            {
                bool dropped = _doorDropped;
                _doorDropped = false;
                _inDoorAlarm = false;
                if (!dropped || !Watch)
                    return;
                GmValue tag = Game.Global["position_tag"];
                if (!Same(tag, _tagAtDrop))
                {
                    Game.Global["position_tag"] = _tagAtDrop;
                    _context.Log($"A refused room change left position_tag \"{Text(tag)}\" set with no room change to"
                        + $" spend it - back to \"{Text(_tagAtDrop)}\"");
                }
            });
    }

    /// <summary>Whether a shared world's game is on to watch at all.</summary>
    private bool Watch => _session.Connected && _inSharedWorld() && Gm.InGame;

    public void Clear()
    {
        _dropped = false;
        _doorDropped = false;
        _inDoorAlarm = false;
        _tagAtDrop = default;
        _lastTag = _lastX = _lastY = default;
        _lastPlayer = default;
        _seen = false;
    }

    public void Tick()
    {
        if (!Watch)
        {
            Clear();
            return;
        }

        GmValue tag = Game.Global["position_tag"];
        GmValue localX = Game.CallScript("scr_atr", default, "localX", default);
        GmValue localY = Game.CallScript("scr_atr", default, "localY", default);
        Instance player = Game.CallBuiltin("instance_find", (int)GameObjectId.o_player, 0).AsInstance.Persist();
        bool arrival = _seen && !player.Equals(_lastPlayer);

        if (_dropped && !arrival)
        {
            // Written after the refused call, outside a door's event (none known to): back to what stood at it.
            if (!Same(tag, _tagAtDrop) && !Same(tag, _lastTag))
            {
                Game.Global["position_tag"] = _tagAtDrop;
                _context.Log($"A refused room change left position_tag \"{Text(tag)}\" set with no room change to"
                    + $" spend it - back to \"{Text(_tagAtDrop)}\"");
            }
            // Written before the refused call - the jail teleport, the stairs, a caravan ride: they set, then call.
            else if (Same(tag, _tagAtDrop) && !Same(tag, _lastTag))
            {
                Game.Global["position_tag"] = _lastTag;
                _context.Log($"A refused room change left position_tag \"{Text(tag)}\" set with no room change to"
                    + $" spend it - back to \"{Text(_lastTag)}\"");
            }
            // The tile transition's localX/localY: the next arrival that reads them would stand at its tile.
            if (!Same(localX, _lastX) || !Same(localY, _lastY))
            {
                Game.CallScript("scr_atr_set_simple", default, "localX", _lastX);
                Game.CallScript("scr_atr_set_simple", default, "localY", _lastY);
                _context.Log("A refused room change left localX/localY set with no room change to spend them - cleared");
            }
        }

        _dropped = false;
        _lastTag = tag;
        _lastX = localX;
        _lastY = localY;
        _lastPlayer = player;
        _seen = true;
    }

    private static bool Same(GmValue a, GmValue b) => a == b;

    private static string Text(GmValue value)
        => value.Kind == GmKind.String ? value.AsString : value.Kind.ToString().ToLowerInvariant();
}
