timestamp = -4;

panicDefault = function()
{
    if (timestamp == -4 || scr_timeGetPassed(timestamp, 2) >= 6)
    {
        scr_globaltile_set("NPCPanicState", "cheel");
        timestamp = scr_timeGetTimestamp();
    }
};

if (!global.is_load_game)
    timestamp = scr_timeGetTimestamp();
