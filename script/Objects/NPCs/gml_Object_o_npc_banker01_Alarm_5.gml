event_inherited();

with (206099)
{
    if (scr_globaltile_get("vault_is_open") && !scr_npc_banker_check_reputation_hatred())
    {
        is_crime_door = false;
        is_lock = false;
    }
    else
    {
        is_crime_door = true;
        is_lock = true;
    }
}
