if (instance_exists(owner) && instance_exists(target))
{
    var _wd = -50;
    var _stagger = 40 + (2 * owner.AGL) + (2 * owner.PRC);
    
    with (owner)
    {
        scr_skill_call_passive(6595, id, other.target);
        Weapon_Damage += _wd;
        Hit_Chance += 10;
        Stagger_Chance += _stagger;
    }
}
