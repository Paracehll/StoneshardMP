if (instance_exists(owner) && instance_exists(target))
{
    var _hp = target.HP;
    var hit;
    
    with (owner)
    {
        scr_skill_hit(10938);
        hit = scr_skill_attack("any");
    }
    
    if (hit && instance_exists(target) && owner.attack_result != "fumble" && owner.attack_result != "fumbleBlock")
    {
        if (target.HP > 0 && target.Body_Part == "head")
        {
            var _damage = _hp - target.HP;
            
            if (_damage >= (0.05 * target.max_hp))
            {
                scr_effect_create(5916, 2, target, target);
                
                with (target)
                {
                    scr_audio_play_at(362);
                    
                    with (scr_guiAnimation(30, 1, 1, 0))
                        scr_set_lt();
                }
            }
        }
    }
}

event_inherited();
