if (instance_exists(owner))
{
    with (o_Bandit)
    {
        if (id != other.owner)
        {
            var _distance = scr_tile_distance(id, other.owner);
            
            if (_distance <= other.owner.VSN)
            {
                if (state != "attack" && state != "npc combat")
                {
                    if (other.owner.state == "attack")
                    {
                        alarmPercent = 100;
                        scr_stateAttackAbs();
                    }
                    else
                    {
                        scr_stateNPCCombatAbs();
                    }
                    
                    scr_morale_add(75);
                }
                
                with (scr_guiAnimation(14774, 1, 1, 0))
                    scr_set_lt();
                
                if (!audio_is_playing(snd_skill_raise_the_banner_target))
                    scr_audio_play_at(2327);
                
                scr_effect_create(6107, irandom_range(10, 15), id, id, 1, false);
            }
        }
    }
    
    instance_destroy();
}
else
{
    instance_destroy();
}
