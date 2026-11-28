if (instance_exists(target) && !is_player(target))
{
    buff_snd = 1239;
    
    if (object_is_ancestor(target.object_index, o_NPC))
        buff_snd = -4;
}

event_inherited();

with (target)
{
    if (is_life)
        diss = 200;
    
    ds_map_add(other.data, "EVS", min(-EVS, -25));
    ds_map_add(other.data, "Swimming_Cost", 50);
    scr_enemy_toggle_flight(false);
}

if (!is_load)
{
    duration = min(duration, 2);
    scr_characterBuffReceived("immob");
}
