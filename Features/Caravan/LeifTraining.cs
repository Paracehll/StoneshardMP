using System;
using StoneForge;
using StoneshardMP.Net;

// Leif's Personal Training, for the party: whoever pays for it trains everyone.
[assembly: HookScript(nameof(Scripts.scr_caravanFollowerPerkPersonalTraining))]

namespace StoneshardMP.Features.Caravan;

// In a shared world, one player's payment for Leif's Personal Training trains the whole party. The payer's game
// runs the game's own script - its money, the perk's cooldown, Leif's gift spent, all as the game has them - with
// the training's type taken from the payer's local setting (MpSettings' LeifTraining) instead of the type the
// dialogue's choice named, and word goes out to the others (LeifTrainingPacket). Every other game then does the
// training over for itself - the game script's giving, without its paying: the training each player takes is that
// player's own setting's (the packet carries only whether Leif's gift was up when the payer paid - its one and a
// half on the training's experience and its length, for everyone), the experience as scr_get_XP gives it at each
// player's own level, the effect's length as the game and StatusLength have it. The perk's cooldown and the gift's
// spending are the caravan's shared state (CaravanSync), so only the payer's game sets them. Alone, the script
// runs as the game wrote it - the dialogue's choice and all.
public sealed class LeifTraining
{
    // The four trainings, in the setting's options' order: the buff's name is the type's, as the game's own
    // DialogueData names it ("o_b_" + the type + "_training"). Agility is the game's default, and ours too.
    private static readonly string[] Types = { "strength", "endurance", "agility", "coordination" };

    private readonly Session _session;
    private readonly MpSettings _settings;
    private readonly Func<bool> _inSharedWorld;
    // Whether Leif's gift was up when the payer paid: Before reads it (the script's last line spends it), After
    // sends it on. The game's thread runs one call at a time, so a field serves between the two.
    private bool _gift;

    public LeifTraining(ModContext context, Session session, MpSettings settings, Func<bool> inSharedWorld)
    {
        _session = session;
        _settings = settings;
        _inSharedWorld = inSharedWorld;
        session.On<LeifTrainingPacket>(Receive);
        // The payer: the training's type is this setting's, not the dialogue's choice - the script runs on with
        // the type swapped into its argument, money, cooldown, gift and all, and its After tells the others.
        Scripts.scr_caravanFollowerPerkPersonalTraining.Before(context, call =>
        {
            if (!_inSharedWorld())
                return false;
            if (call.Args.Length > 0)
                call.Args[0] = (GmValue)$"o_b_{LocalType()}_training";
            _gift = Game.CallScript("scr_caravanFollowerEventLeifGiftTrainingIsActive", default).AsBool;
            return false;
        });
        Scripts.scr_caravanFollowerPerkPersonalTraining.After(context, _ =>
        {
            if (_inSharedWorld())
                _session.Send(new LeifTrainingPacket(_gift));
        });
    }

    // Another player paid Leif: our training too - ours from our own setting, the experience as the game gives it
    // at our level, the log and the training's count as the script writes them. What the payer's run of the script
    // did of the shared state - the cooldown, the gift spent - is already ours by CaravanSync, and its money was
    // its payer's; what's left here is the training itself, as the script gives it (scr_effect_create's length
    // going through StatusLength's hook as any effect's does).
    private void Receive(RemotePlayer _, LeifTrainingPacket packet)
    {
        if (!_inSharedWorld())
            return;
        int level = Game.CallScript("scr_atr", default, "LVL", default).AsInt;
        double multiplier = packet.Gift ? 1.5 : 1;
        Game.CallScript("scr_effect_create", default, Gm.AssetGetIndex($"o_b_{LocalType()}_training"), 2880 * multiplier);
        double xp = Game.CallScript("scr_get_XP", default, (100 + 10 * level) * multiplier).AsReal;
        using (GmArray names = GmArray.From(new[] { Game.CallScript("scr_actionsLogGetName", default, 5376) }))
            Game.CallScript("scr_actionsLogXP", default, "trainXPLeif", names, xp);
        Game.CallScript("scr_characterStatsUpdateAdd", default, "trainingsLeif", 1);
    }

    // The training our local setting names, clamped to the four.
    private string LocalType() => Types[Math.Clamp(_settings.LeifTraining.Value, 0, Types.Length - 1)];
}