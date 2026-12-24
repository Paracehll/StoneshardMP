using System;
using StoneForge;
using StoneshardMP.Net;

// The gamekeeper's brew (Ranger Brew), for the party: whoever drinks it, everyone is strengthened by it.

namespace StoneshardMP.Features.Caravan;

// In a shared world, one player's drink of the gamekeeper's brew (the Gamekeepers_Brew perk's brew) strengthens
// the whole party. The drinker's game runs the game's own use event - the brew spent, its buff made on the
// drinker, the turn taken, all as the game has them - and, once the event is done, says it on
// (GamekeepersBrewPacket). Every other game then gives its own player the buff that drink made: the game's own
// making of it (scr_effect_create, as the use event makes it - the brew's buff for its 2880 turns, its length as
// StatusLength and the host's rule have it), the buff's own doings - its data and its turns' tick - running on it
// here as anywhere. The drink's own doings - the item spent, the log line, the turn - stay the drinker's; what
// travels is the benefit alone. The brews are the drinker's own items (the perk gives them to the one who paid),
// so only the one who holds a brew can start this. Alone, the drink is as the game wrote it.
// (The hook is the drink's own use event and not scr_effect_create: the game makes this buff again on a room's
// change and on a load - a making's word would carry those back as drinks, round and round past any hold - while
// the use event runs on a drink alone.)
public sealed class GamekeepersBrew
{
    // The brew's buff and the turns its own use event gives it (o_inv_gamekeeper_brew's use makes the buff with
    // scr_effect_create for 2880 turns; the buff is named here as the game's own data names it).
    private const string Buff = "o_b_gamekeeper_brew";
    private const double Turns = 2880;

    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;

    public GamekeepersBrew(ModContext context, Session session, Func<bool> inSharedWorld)
    {
        _session = session;
        _inSharedWorld = inSharedWorld;
        session.On<GamekeepersBrewPacket>(Receive);
        // The drinker: the game's own use event runs whole - the brew spent and its buff made - and the word goes
        // out after it, so a drink is said on only once it has happened.
        context.OnCode("gml_Object_o_inv_gamekeeper_brew_Other_24", after: (_, _) =>
        {
            if (_inSharedWorld())
                _session.Send(new GamekeepersBrewPacket());
        });
    }

    // Another player drank the brew: our player strengthened too - the game's own making of the buff, as the use
    // event makes it (scr_effect_create's turns going through StatusLength's hook as any effect's does).
    private void Receive(RemotePlayer _, GamekeepersBrewPacket packet)
    {
        if (!_inSharedWorld())
            return;
        Game.CallScript("scr_effect_create", default, Gm.AssetGetIndex(Buff), Turns);
    }
}
