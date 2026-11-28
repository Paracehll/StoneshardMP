event_inherited();
var _ignore_interact = true;
var _filter = scr_barrier_filter;

if (scr_is_weapon_type_shooting())
{
    _ignore_interact = true;
    _filter = scr_barrier_filter;
    
    if (!(scr_is_ammo_exist() || scr_crossbow_is_armed()))
    {
        can_skill_use = false;
        exit;
    }
}
else
{
    _filter = scr_filter;
    
    if (scr_is_weapon_type_any_hand("spear"))
        _ignore_interact = true;
    else
        _ignore_interact = false;
}

if (scr_is_weapon_type_any_hand("all"))
{
    with (child_skill)
    {
        ignore_interact = _ignore_interact;
        filter = _filter;
    }
}
else
{
    can_skill_use = false;
}
