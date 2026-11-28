function scr_enemy_spawn_wraith(arg0 = -4, arg1 = 5376)
{
    skill = "Wraith_Summoning";
    var _x = x;
    var _y = y;
    
    if (instance_exists(owner))
    {
        _x = owner.x;
        _y = owner.y;
    }
    else if (instance_exists(arg1))
    {
        _x = arg1.x;
        _y = arg1.y;
    }
    else
    {
        return -4;
    }
    
    var _spell_id = scr_cast_spell(46, arg1, owner, 0, _x, _y, false, name, "s_wraithsummon_");
    
    with (_spell_id)
    {
        if (arg0 == -4)
            arg0 = scr_globaldungeonTierGet();
        
        spawn_unit = scr_FindMobByTag("Any", "Any", arg0, "", "spectre", true);
    }
}
