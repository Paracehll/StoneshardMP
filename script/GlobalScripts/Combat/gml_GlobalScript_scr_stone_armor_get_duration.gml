function scr_stone_armor_get_duration()
{
    if (!instance_exists(owner))
        return 0;
    
    var base_dur = 4;
    var _inst = scr_instance_exists_in_list(6097, owner.buffs);
    
    if (instance_exists(_inst))
        base_dur += (_inst.stage * 4);
    
    base_dur = scr_skill_get_duration(base_dur, owner);
    return base_dur;
}
