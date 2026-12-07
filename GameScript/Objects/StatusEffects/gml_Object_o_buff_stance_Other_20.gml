event_inherited();

if (instance_exists(target))
{
    if (!target.force_attack || global.contrattack)
    {
        if (weapon == "" || scr_is_weapon_type_any_hand(weapon) || !is_player(target))
        {
            if (duration < max_duration)
                duration++;
            
            var _can_lose_stage = !target.is_offhand_attack;
            
            if (!_can_lose_stage && !scr_two_hands_check(true))
                _can_lose_stage = true;
            
            if (can_lose_stage && _can_lose_stage)
            {
                if (stage > 1)
                    stage -= 1;
                
                can_lose_stage = false;
            }
        }
    }
}
