function scr_penalty_enemy_attack()
{
    if (is_player())
    {
        with (o_enemy)
        {
            if (is_shoot)
                continue;
            
            if (ai_is_on)
            {
                if (!isFakeMob)
                {
                    if (visible)
                    {
                        if (state == "attack")
                        {
                            if (target == other.id)
                            {
                                if (ds_list_empty(lock_attack))
                                {
                                    if (scr_tile_distance(id, other.id) <= 1)
                                    {
                                        if (!is_cast_spell)
                                        {
                                            if (havePenaltyAttack)
                                            {
                                                var _chance = 75;
                                                
                                                if (scr_passive_skill_is_open(6594, other.id))
                                                    _chance = 25;
                                                
                                                if (scr_chance_value(_chance))
                                                {
                                                    scr_stop_player();
                                                    
                                                    if (!scr_dialogue_complete("oppattack"))
                                                    {
                                                        scr_dialogue_complete("oppattack", true);
                                                        scr_hintCreate(50, global.cameraHeight / 2, "oppattack", 1, -4, 0, 0, 1);
                                                    }
                                                    
                                                    scr_actionsLog("penaltyAttack", [scr_actionsLogGetName(other.id)]);
                                                    var _knockback_chance = Knockback_Chance;
                                                    Knockback_Chance = 0;
                                                    scr_attack(other.id);
                                                    Knockback_Chance = _knockback_chance;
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
        }
    }
}
