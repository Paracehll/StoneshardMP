if (!instance_exists(door) || !parent || instance_exists(o_container_parent))
{
    event_user(15);
    exit;
}

var chance = (73 + scr_atr("AGL") + (0.5 * scr_atr("PRC"))) - (door.LVL * 3);

if (door.LVL >= 100 || door.isQuest)
{
    chance = 0;
    delete_parent = false;
}
else if (room == r_p_tutorial)
{
    chance = 100;
}

with (door)
    diss = -200;

if (scr_chance_value(chance))
{
    with (door)
    {
        scr_damage_info(id, ds_list_find_value(global.other_hover, 25), 0);
        
        if (instance_is(id, 7044))
            scr_psy_change("MoraleSituational", 1, "chest_unlock");
        
        scr_actionsLog("breakLockSuccess", [scr_actionsLogGetName(5376), scr_actionsLogGetName(id)]);
        scr_random_speech("lockPicked");
        audio_play_sound(snd_unlocking_success, 3, 0);
        
        if (object_is_ancestor(object_index, o_villageDoorsEnter) || is_crime_door)
            scr_npc_disorder();
        
        is_lock = false;
    }
    
    delete_parent = false;
    scr_characterStatsUpdateAdd("lockpickSuccess", 1);
}
else if (!(door.LVL >= 100 || door.isQuest))
{
    scr_characterStatsUpdateAdd("lockpickFail", 1);
    
    with (door)
    {
        if (object_is_ancestor(object_index, o_villageDoorsEnter) || is_crime_door)
            scr_npc_disorder();
    }
    
    scr_damage_info(door, ds_list_find_value(global.other_hover, 26), 0);
    scr_actionsLog("breakLockFail", [scr_actionsLogGetName(5376), scr_actionsLogGetName(door)]);
    scr_random_speech("lockFailed");
    audio_play_sound(snd_unlocking_failure, 2, 0);
}
else if (door.isQuest)
{
    with (o_player)
        scr_random_speech("door_barred", 100, id);
}

event_inherited();
