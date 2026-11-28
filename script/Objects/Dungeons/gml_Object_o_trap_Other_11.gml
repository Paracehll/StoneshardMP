if (instance_exists(target))
{
    if (is_visible())
    {
        var trap_snd = scr_audio_play_at(sound_dmg);
        scr_audio_play_at(choose(1553, 1554, 1555, 1556, 1557));
    }
    
    if (dmg > 0)
    {
        Bodypart = "";
        
        with (target)
        {
            if (other.faction_key == "Player" && !is_player())
            {
                if (instance_exists(o_player))
                {
                    last_attacker = o_player.id;
                    
                    if (scr_atr("classKey") == "Beastslayer")
                        scr_random_speech("trapNetHilda");
                }
            }
            
            if (other.inDisarmingProcess)
                other.Bodypart = scr_choose_body_part(choose("rhand", "lhand"));
            else
                other.Bodypart = scr_choose_body_part(choose("rlegs", "legs"));
            
            if (faction_key == "Brigand")
            {
                scr_random_speech("trapBandit", -4, id);
            }
            else if (is_player())
            {
                scr_random_speech("trapHit");
                scr_characterStatsUpdateAdd("trapsTriggered", 1);
            }
        }
        
        var _dmg = scr_damage_calculation(target, 1, 0, Bodypart);
        
        if (scr_actionsLogVisible(target))
            scr_actionsLog("triggerTrap", [scr_actionsLogGetName(target), scr_actionsLogGetName(id), scr_colorTextStringColorTagApply(_dmg, "~w~"), scr_actionsLogGetTargetBodypart(target)]);
        
        scr_simple_damage(target, _dmg);
        scr_damage_info(target, _dmg, 0);
        
        if (isPhysicalDamage)
        {
            with (target)
                scr_blood_emit(10 + random(10), 5 + random(10), 90, 0);
        }
        
        with (target)
            scr_skill_call_buff(1568);
    }
    
    event_user(3);
    is_disarm = true;
}
