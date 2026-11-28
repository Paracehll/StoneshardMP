function scr_enemy_hit()
{
    var _hit = 0;
    var _FOV_validate = scr_enemy_can_attack_from_FOV(target, id);
    
    if (ds_list_empty(lock_attack) && _FOV_validate)
    {
        var _can_attack = (object_index == o_npc_guard_brynn_arbalester && scr_tile_distance(id, target) <= range) || scr_can_interract(target, range, 0);
        
        if (instance_exists(target) && instance_is(target, 3804))
        {
            if (scr_instance_exists_in_list(5233, target.buffs))
                _can_attack = false;
        }
        
        if (_can_attack)
        {
            if (attack_voice_tag != "")
                scr_random_speech(attack_voice_tag, -4, id);
            
            if (faction_key == "Brigand" && instance_exists(target) && target.typeID == "beast")
                scr_random_speech("combatBeastBandit", -4, id);
            
            if (is_shoot && isGround != -1)
            {
                if (crossbowIsLoaded || !isCrossbowmanEnemy)
                {
                    reload = !reload;
                    var _x = target.draw_x;
                    var _y = target.draw_y;
                    var _target = scr_shoot_target_miss(target, id);
                    
                    if (_target)
                    {
                        _hit = scr_throw(_target, false, target);
                        scr_skill_call_buff(5929, id);
                        
                        if (isCrossbowmanEnemy)
                            crossbowIsLoaded = false;
                    }
                }
                else
                {
                    crossbowIsLoaded = true;
                    scr_audio_play_at(choose(1329, 1330, 1331));
                    scr_guiAnimation(96, 1, 1, false);
                    scr_actionsLog("crossbowReload", [scr_actionsLogGetName(id)]);
                }
            }
            else if (!is_shoot || scr_tile_distance_min(id, target) == 1)
            {
                _hit = scr_attack(target);
            }
        }
    }
    
    return _hit;
}
