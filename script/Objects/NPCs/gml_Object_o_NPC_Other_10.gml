if (!ai_is_on)
    exit;

var _target = target;
var _state = state;

if (!first_move)
{
    if (!is_simple)
    {
        logFOVTurns = max(0, logFOVTurns - 1);
        scr_npc_crime_validate();
    }
    
    if ((instance_exists(o_player) && o_player.is_agred_npc) || global.Upspeed)
        script_execute(scr_enemy_choose_state_new);
}

if (state == "attack" || state == "flee" || state == "npc combat" || state == "search" || state == "alarm")
{
    if (is_neutral)
    {
        _state = state;
        state = "idle";
        scr_update_FSM_NPC();
        state = _state;
        
        if (fight_sprite != -4)
        {
            if (instance_exists(o_db_dark))
                scr_enemy_toggle_torch(false);
            
            scr_npc_change_sprite_idle(fight_sprite);
        }
        
        is_neutral = false;
        scr_villagePanicOn();
    }
}
else if (instance_exists(o_db_crime) && !scr_villagePanicGet())
{
    if (is_neutral)
        state = _state;
}
else if (!scr_villagePanicGet())
{
    if (!is_neutral)
    {
        previous_target = -4;
        
        if (state != "KO")
        {
            sprite_index = default_sprite;
            spr = sprite_index;
        }
    }
    
    is_neutral = true;
    target = _target;
}

if (!is_neutral && state != "transition")
{
    step = 1;
    
    if (instance_exists(target))
    {
        if (!object_is_ancestor(target.object_index, o_unit))
            target = -4;
    }
    
    event_inherited();
}

first_move = false;
