var _parent = scr_search_inventory_instance_by_data(parent);
var _delete = false;

if (_parent != -4)
{
    with (_parent)
    {
        if (scr_inv_atr("Duration") <= 1)
        {
            _delete = true;
            instance_destroy();
        }
        else
        {
            scr_duration_decrese_simple(1, id);
        }
    }
}
else
{
    scr_duration_decrese_backpack(parent, 1);
    
    if (!ds_exists(parent, ds_type_map))
    {
        _delete = true;
        parent = -4;
    }
}

if (_delete)
{
    with (o_player)
    {
        scr_animationCreate(x, y, 6289, -10000, true, false, false);
        audio_play_sound(snd_gui_anim_crowbar_end_destroy, 3, 0);
    }
    
    event_user(6);
    exit;
}

var _lvl = 0;
var _chance = 0;

with (door)
{
    _lvl = LVL;
    
    if (object_is_ancestor(object_index, o_trap))
        _chance = (100 * (disarm_chance / 100)) + (0.5 * scr_atr("STR"));
    else
        _chance = (12 + (0.5 * scr_atr("STR"))) - _lvl;
}

var _final_chance = clamp(_chance, 0, 100);

if (scr_chance_value(_final_chance))
{
    audio_stop_sound(snd);
    audio_play_sound(snd_gui_anim_crowbar_end, 3, 0);
    
    with (o_player)
    {
        diss += 150;
        other.animation.sprite_index = s_gui_anim_crowbar_end;
        other.animation.image_index = 0;
    }
    
    with (door)
    {
        if (!object_is_ancestor(object_index, o_trap))
        {
            is_lock = false;
            event_user(3);
            diss = 400;
            ediss = diss;
            scr_actionsLog("crowbarSuccess", [scr_actionsLogGetName(5376), scr_actionsLogGetName(id)]);
        }
        else
        {
            disarm_chance += 100;
            inside_preditor = true;
            event_user(5);
            event_user(0);
            inside_preditor = false;
        }
    }
    
    instance_destroy();
}
else
{
    if (!audio_is_playing(snd))
        snd = audio_play_sound(choose(snd_gui_anim_crowbar_loop_1, snd_gui_anim_crowbar_loop_2, snd_gui_anim_crowbar_loop_3, snd_gui_anim_crowbar_loop_4), 4, 0);
    
    with (o_player)
    {
        other.animation.sprite_index = s_gui_anim_crowbar_loop;
        diss += 50;
    }
    
    with (door)
        diss += 100;
}

scr_noise_produce(16, o_player.x div 26, o_player.y div 26);
scr_fatigue_change(0.1, true);
scr_allturn();
scr_random_speech("crowbarUsed");
var _is_crime = false;

with (o_NPC)
{
    if (is_sleeping && scr_tile_distance(id, 5376) < o_player.VSN)
    {
        event_user(7);
        state = "idle";
        scr_update_FSM_NPC();
        state = "move_to_work";
        state_kd = 5;
        _is_crime = true;
    }
}

if (_is_crime)
{
    event_user(6);
    scr_npc_disorder();
}
else
{
    alarm[5] = 30;
}
