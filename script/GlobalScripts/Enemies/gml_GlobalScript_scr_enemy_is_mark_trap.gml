function scr_enemy_is_mark_trap(arg0)
{
    if (faction_key == arg0.faction_key)
        return true;
    
    return canDisarm;
}
