if (instance_exists(o_player))
{
    with (o_unit)
    {
        if (scr_instance_exists_in_list(6043) && global.bleedIndicator)
        {
            if (instance_exists(o_controller))
            {
                if (o_controller.show_agred_state)
                {
                    if (id != o_player.id)
                    {
                        if (!instance_exists(o_UIP_debuff_bleed_indicator))
                        {
                            with (instance_create_depth(x, y, -11020, o_UIP_debuff_bleed_indicator))
                                parent = other.id;
                        }
                    }
                }
            }
        }
        
        if (scr_instance_exists_in_list(5922) && global.immobIndicator)
        {
            if (instance_exists(o_controller))
            {
                if (o_controller.show_agred_state)
                {
                    if (id != o_player.id)
                    {
                        if (!instance_exists(o_UIP_debuff_immobilize_indicator))
                        {
                            with (instance_create_depth(x, y, -11020, o_UIP_debuff_immobilize_indicator))
                                parent = other.id;
                        }
                    }
                }
            }
        }
        
        if (scr_instance_exists_in_list(5923) && global.immobIndicator)
        {
            if (instance_exists(o_controller))
            {
                if (o_controller.show_agred_state)
                {
                    if (id != o_player.id)
                    {
                        if (!instance_exists(o_UIP_debuff_immobilize_indicator))
                        {
                            with (instance_create_depth(x, y, -11020, o_UIP_debuff_immobilize_indicator))
                                parent = other.id;
                        }
                    }
                }
            }
        }
        
        if (scr_instance_exists_in_list(5917) && global.staggIndicator)
        {
            if (instance_exists(o_controller))
            {
                if (o_controller.show_agred_state)
                {
                    if (id != o_player.id)
                    {
                        if (!instance_exists(o_UIP_debuff_stagger_indicator))
                        {
                            with (instance_create_depth(x, y, -11020, o_UIP_debuff_stagger_indicator))
                                parent = other.id;
                        }
                    }
                }
            }
        }
    }
}

scr_enemy_pf_update();
scr_unit_skill_cache_refresh();

if (enemy_pattern_switch == "supporter")
{
    var _ally_count = 0;
    var _ally_count_need = 1;
    var _supporter = id;
    
    with (o_enemy)
    {
        if (id == _supporter)
            continue;
        
        if (faction_key != _supporter.faction_key)
            continue;
        
        if (scr_enemy_vision_check(_supporter, id))
            _ally_count++;
        
        if (_ally_count >= _ally_count_need)
        {
        }
    }
    
    if (_ally_count >= _ally_count_need)
    {
        Pattern = "Mage";
        is_mage = true;
    }
    else
    {
        Pattern = "Melee";
        is_mage = false;
    }
}

last_range_damage++;

if (last_skill_damage)
{
    last_skill_damage_counter++;
    
    if (last_skill_damage_counter > 2)
        last_skill_damage = 0;
}

is_use_skill = false;

if (is_cast_spell)
{
    is_cast_spell--;
    exit;
}

if (ai_is_on)
{
    if (!object_is_ancestor(object_index, o_NPC))
    {
        logFOVTurns = max(0, logFOVTurns - 1);
        scr_alarm_update();
        scr_alarm_vision_update();
        script_execute(scr_enemy_choose_state_new);
    }
    
    scr_trap_find_enemy();
    scr_update_FSM_new();
}

scr_morale_restore();
is_ally_death = false;
