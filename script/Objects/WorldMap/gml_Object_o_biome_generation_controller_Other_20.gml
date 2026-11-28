scr_locationRoomPresetSpawnersExecute(3970, "static", "room", "default");

if (scr_globaltile_get("ShoreDirection", global.playerGridX, global.playerGridY, "N/A") == "N/A")
    scr_graves_generation();

with (c_rivershore)
    event_user(0);
