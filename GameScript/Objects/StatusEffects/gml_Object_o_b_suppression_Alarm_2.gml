stage = 1;
event_inherited();

if (!is_load && instance_exists(owner))
{
    event_user(11);
    
    if (is_player(owner))
    {
        if (owner.isCrossbowman)
            duration = 15 + !owner.buffs_is_change;
    }
    else if (owner.isCrossbowmanEnemy)
    {
        duration = 15 + !owner.buffs_is_change;
    }
}
