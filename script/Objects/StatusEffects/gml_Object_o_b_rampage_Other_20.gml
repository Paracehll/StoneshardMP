event_inherited();

if (scr_is_weapon_type_any_hand(weapon) || !is_player(target))
{
    attack_count++;
    
    if (attack_count == 3 && instance_exists(owner))
    {
        var _wd = math_round(20 + (owner.STR * 0.5));
        var _id = id;
        var _dmg = 0;
        
        with (attacker_target)
            _dmg = math_round(min(max_hp * 0.15, _wd));
        
        with (target)
            Slashing_Damage += _dmg;
        
        attack_count = 0;
    }
}

if (global.hitcount == 1)
    image_index = attack_count + 1;
else
    image_index = 0;
