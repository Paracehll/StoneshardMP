function scr_enemy_range_tile_can_use_skill(arg0 = id)
{
    with (arg0)
    {
        if (!is_mage)
            return false;
        
        return MP > (max_mp * 0.1);
    }
    
    return false;
}
