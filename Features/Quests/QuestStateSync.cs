using System;
using StoneForge;
using StoneshardMP.Features.Join;
using StoneshardMP.Features.World;
using StoneshardMP.Net;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Quests;

// The world's story given to a game that joined it without the world's state - a client making its own new character
// (JoinSave.BuildSave has no character of its in the host's save): the host's quests (global questsDataMap) and the
// quest book's list (global journalDataMap's questsList) as they are there. What QuestSync shares is only what's
// called while everyone's in: a quest started before the client joined arrived with no call to make, and stayed the
// host's alone - the client's quest triggers (which run on its own too) and dialogue conditions read its own empty
// state, so the winery's stolen wine's camp trigger destroyed itself there, and the confrontation could never be had.
// From then on it's QuestSync's way: every quest change is a shared call, in both directions.
public sealed class QuestStateSync
{
    private static readonly long AskAgainMs = 2_000;

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly JoinManager _join;
    // Client: this world's story received (asked again when we're back in a world after leaving or its reload).
    private bool _got;
    private long _askedAt;

    public QuestStateSync(ModContext context, Session session, JoinManager join)
    {
        _context = context;
        _session = session;
        _join = join;
        session.On<QuestStatePacket>(Receive);
    }

    // Client: ask while we're in the world with the game's quest state to put it in, till it's given.
    public void Tick()
    {
        if (_session.Mode != Session.SessionMode.Client || !_join.ClientInWorld)
        {
            _got = false;
            return;
        }
        if (_got || Game.Global["questsDataMap"].AsDsMap is not { Exists: true }
            || Environment.TickCount64 - _askedAt < AskAgainMs)
            return;
        _askedAt = Environment.TickCount64;
        _session.Send(new QuestStatePacket(SharedWorld.WorldSeed(), Array.Empty<byte>(), Array.Empty<byte>()), 0);
    }

    private void Receive(RemotePlayer sender, QuestStatePacket packet)
    {
        if (packet.Seed != SharedWorld.WorldSeed())
        {
            _context.Log($"{sender.Name}'s quest state ignored: another world (seed {packet.Seed}, ours {SharedWorld.WorldSeed()})");
            return;
        }
        if (packet.Quests.Length == 0)
        {
            Answer(sender, packet);
            return;
        }
        Take(packet);
    }

    // Host: the state as it is here.
    private void Answer(RemotePlayer sender, QuestStatePacket packet)
    {
        if (_session.Mode != Session.SessionMode.Host || !JoinSave.HostInWorld())
            return;
        string quests = Game.Global["questsDataMap"].AsDsMap is { Exists: true } questMap ? questMap.ToJson() : "{}";
        string journal = Game.Global["journalDataMap"].AsDsMap is { Exists: true } journalMap ? journalMap.ToJson() : "{}";
        _session.Send(new QuestStatePacket(packet.Seed, JoinCompression.Compress(quests), JoinCompression.Compress(journal)),
            sender.Slot);
        _context.Log($"{sender.Name} asked for the world's quest state: {quests.Length} characters sent");
    }

    // Client: the quests become the world's (a fresh game's empty map traded for it - every read of a quest goes
    // through the global, and the game holds none of its sub-maps elsewhere); the book's list takes the world's
    // quests it doesn't have (as scr_journalTaskAdd adds: what's there stays).
    private void Take(QuestStatePacket packet)
    {
        if (_session.Mode != Session.SessionMode.Client || !_join.ClientInWorld)
            return;
        DsMap quests;
        try { quests = DsMap.FromJson(JoinCompression.Decompress(packet.Quests)) ?? throw new FormatException("quests didn't read"); }
        catch (Exception e)
        {
            _context.Log($"The world's quest state didn't read: {e.Message}");
            return;
        }
        Game.Global["questsDataMap"] = quests;
        if (Game.Global["journalDataMap"].AsDsMap is { Exists: true } journal
            && DsMap.FromJson(JoinCompression.Decompress(packet.Journal)) is { } theirs
            && theirs.GetList("questsList") is { } theirList && journal.GetList("questsList") is { } ours)
        {
            for (int i = 0; i < theirList.Count; i++)
            {
                GmValue quest = theirList[i];
                bool have = false;
                for (int j = 0; j < ours.Count && !have; j++)
                    have = ours[j].AsString == quest.AsString;
                if (!have)
                    ours.Add(quest);
            }
        }
        _got = true;
        _context.Log("The world's quest state taken");
    }
}
