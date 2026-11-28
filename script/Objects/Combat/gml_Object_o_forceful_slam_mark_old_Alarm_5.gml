var _is_player = is_player(owner);

with (owner)
{
    if (_is_player)
        turn_available = true;
}

if (instance_exists(target) && scr_tile_distance_min(owner, target) == 1)
{
    with (owner)
    {
        scr_skill_attack("2hmace");
        scr_atr_calc_combat();
        scr_skill_hit();
        
        if (other.target.HP < 1)
            scr_skill_call_passive(6631, id);
    }
}

instance_destroy();
