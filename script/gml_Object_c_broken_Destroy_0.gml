event_inherited();
var a = scr_audio_play_at(death_sound);
broke_inst = instance_create_depth(x, y, 0, corpse_type);

if (destroyDustAvailable)
{
    scr_dust_emition(12, 5, drawdir, 10, x, y);
    scr_dust_emition(6, 4, drawdir, 20, x, y);
}

if (is_player(last_attacker))
    scr_characterStatsUpdateAdd("destroyedObjects", 1);

if (!instance_exists(o_loot_collector))
{
    with (instance_create_depth(x, y, 0, o_loot_collector))
        name = scr_actionsLogGetName(other.id);
}
