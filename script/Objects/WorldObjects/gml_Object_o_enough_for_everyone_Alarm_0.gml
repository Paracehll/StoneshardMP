if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6077, owner);
    
    with (owner)
    {
        scr_audio_play_at(2089);
        scr_skill_hit(1210);
        scr_skill_attack();
    }
    
    if (instance_exists(target))
    {
        if (!scr_instance_exists_in_list(5927, target.buffs))
        {
            var _buff = scr_effect_create(5927, 0, target, owner);
            
            if (_buff)
            {
                with (_buff)
                    is_attack = true;
            }
            else
            {
                with (o_offhand_atack_skill)
                {
                    alarm[0] = -1;
                    event_perform(ev_alarm, 0);
                }
                
                with (o_pass_skill_unstoppable)
                {
                    is_transit = true;
                    event_user(9);
                    is_transit = false;
                }
            }
        }
    }
    
    event_inherited();
}
else
{
    event_inherited();
}
