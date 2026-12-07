function scr_penalty_player_attack()
{
    if (!is_player())
    {
        if (visible)
        {
            if (instance_exists(o_player))
            {
                if (!isFakeMob)
                {
                    if (ds_list_empty(o_player.lock_attack))
                    {
                        if (scr_tile_distance(id, 5376) <= 1)
                        {
                            var _chance = 50;
                            
                            if (scr_passive_skill_is_open(6594, id))
                                _chance = 25;
                            
                            if (scr_chance_value(_chance) && havePenaltyAttack)
                            {
                                var _last_attacker = last_attacker;
                                var _target = target;
                                var _is_shoot = is_shoot;
                                var _state = state;
                                var _is_o_NPC_ancestor = is_o_NPC_ancestor;
                                
                                with (o_player)
                                {
                                    if (id == _last_attacker || id == _target || _is_shoot || (_state == "flee" && !_is_o_NPC_ancestor))
                                    {
                                        if (!scr_is_weapon_type_shooting())
                                        {
                                            scr_actionsLog("penaltyAttack", [scr_actionsLogGetName(other.id)]);
                                            
                                            if (!scr_dialogue_complete("oppattack"))
                                            {
                                                scr_dialogue_complete("oppattack", true);
                                                scr_hintCreate(50, global.cameraHeight / 2, "oppattack", 1, -4, 0, 0, 1);
                                            }
                                            
                                            scr_attack(other.id);
                                            return true;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    return false;
}
