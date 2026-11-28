if (!instance_exists(target))
    exit;

var _is_player = is_player(target);
var _n = 1;

if (target.faction_key == faction_key)
    _n = 2;

disarm = min(100, disarm_chance + (2 * target.AGL * _n) + target.Trap_Disarm_Chance);

with (target)
    lock_movement = false;

image_speed = 1;

if (scr_chance_value(disarm, 1))
{
    with (target)
    {
        if (other.play_animation)
            scr_guiAnimation(99, 1, 1, 0);
        
        if (faction_key == "Brigand" && other.faction_key == "Player")
            scr_random_speech("trapDisarmBandit", -4, id);
        else if (is_player())
            scr_random_speech("trapDisarm");
    }
    
    is_disarm = true;
    visible = true;
    
    if (instance_exists(o_controller))
        ds_grid_set(o_controller.markgrid, grid_x, grid_y, -4);
    
    if (object_index != o_webtrap)
        audio_play_sound(snd_disarm_trap_success, 3, 0);
    
    with (o_skill_disarm)
        yscale = 1;
    
    diss = 200;
    var xx = x + 13 + random_range(6.5, -6.5);
    part_particles_create(global.main_part, xx, y, global.whitepart, 6);
    scr_damage_info(id, ds_list_find_value(global.other_hover, 27), 0);
    var _xp = -4;
    
    if (_is_player && faction_key != "Player")
    {
        _xp = scr_get_XP(gain_XP);
        scr_psy_change("MoraleSituational", 1, "trap");
    }
    
    if (scr_actionsLogVisible(target))
    {
        scr_actionsLogXP("disarmTrapSuccess", [scr_actionsLogGetName(target), scr_actionsLogGetName(id)], _xp);
        
        if (_is_player)
        {
            scr_random_speech("trap_disarm");
            scr_characterStatsUpdateAdd("trapsDisarmed", 1);
        }
    }
    
    if (object_index == o_trap_caltrops)
        instance_destroy();
    else
        event_user(11);
}
else
{
    scr_actionsLog("disarmTrapFail", [scr_actionsLogGetName(target), scr_actionsLogGetName(id)]);
    scr_damage_info(id, ds_list_find_value(global.other_hover, 26), 0);
    dmg /= 2;
    inDisarmingProcess = true;
    event_user(8);
    inDisarmingProcess = false;
    dmg *= 2;
}

target = -4;
