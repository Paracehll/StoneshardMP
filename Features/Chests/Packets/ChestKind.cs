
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
    // Changes to the sender's open window, in order: one entry a cell, {"c": cell, "j": the item as saved, or null
    // (the cell is empty now)}. Only a window's slots can be changed this way; a closed container waits for Closed.
    Window = 3,
    // The sender's window's contents, asked for by someone just opening it (or what they had as they closed, if they
    // beat the asker's open by a moment): an array of saved items, as Closed's.
    WindowState = 4,
    // Sent to those the sender knows have it open, just as the sender opens it: "tell me what's in yours".
    WindowRequest = 5,
}
