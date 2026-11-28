function scr_attack_shot_block_chance(arg0)
{
    var _isBlock = false;
    
    with (arg0)
    {
        if (Block_Power >= 1 && !isFakeMob)
        {
            if (is_player() && scr_is_weapon_type_any_hand("shield"))
                _isBlock = scr_chance_value(PRR);
            else if (object_is_ancestor(object_index, o_unit))
                _isBlock = can_block && scr_chance_value(PRR);
        }
    }
    
    return _isBlock;
}
