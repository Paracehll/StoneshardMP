event_inherited();

if (is_full_destroy)
{
    if (scr_atr("LVL") <= 5)
    {
        if (scr_globaltile_get("Type", global.playerGridX, global.playerGridY, "N/A") != "Settlement")
        {
            if (instance_exists(last_attacker) && object_is(last_attacker.object_index, 5376))
                scr_steam_achivment("Totally_Bear-able");
        }
    }
}
