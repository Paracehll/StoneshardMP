
namespace StoneshardMP.Features.Chests;

/// <summary>What a ChestPacket says about a container.</summary>
public enum ChestKind : byte
{
    // The sender has it open (it no longer shuts others out: many may look in it at once).
    Opened = 0,
    // The sender closed it: these are its contents now.
    Closed = 1,
    // The place's owner's contents of it, as players come together.
    Contents = 2,
    // Changes to the sender's open window, in order: one entry a cell, either {"c": cell, "w": what the cell held as
    // the sender believed (it's empty now - a taking, or what a swap displaced), or {"c": cell, "j": the item as
    // saved (the cell was empty as the sender had it; a replace is said as an emptying, then a filling)}. Only a
    // window's slots can be changed this way; a closed container waits for Closed.
    // A client moving a slot in a host-owned window may include "m": source cell on
    // its put. If that take is denied, the host also cancels the matching put.
    Window = 3,
    // The sender's window's contents, asked for by someone just opening it (or what they had as they closed, if they
    // beat the asker's open by a moment): an array of saved items, as Closed's.
    WindowState = 4,
    // Sent to those the sender knows have it open, just as the sender opens it: "tell me what's in yours".
    WindowRequest = 5,
    // A client's autosort on a tab of the caravan's storage: "sort it as yours is - the shared tab is your word",
    // answered with a WindowState of the sorted tab.
    SortRequest = 6,
    // A first open of a container nobody has opened (each game's roll of one differs, in the wilds as in dungeons): "I claim
    // the roll of it" - to the host, who grants it to one claimant at a time (RollGranted); the claimant rolls it
    // in its own game and says what it rolled back (RollResult), and the host takes the first roll said for it as
    // the one roll, said to everyone as Contents. Two first opens in one breath thus never roll two loots: the
    // other's stays shut until the taken roll comes (or it opens here, RollResult fallback as any open does).
    RollRequest = 7,
    // The host grants the claim: the claimant's game rolls the container as its first open, at once.
    RollGranted = 8,
    // The claimant's roll of the container, as its window opened (its contents then): to the host alone, for it
    // to take as the place's one roll or answer with the one already taken.
    RollResult = 9,
}
