function scr_surprice_on_rush()
{
    var _pass_skill_dmg = 1;
    
    if (scr_passive_skill_is_open(6521, owner))
        _pass_skill_dmg = 1.5;
    
    return _pass_skill_dmg;
}
