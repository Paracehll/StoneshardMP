var _crit, _fullhp;

if (instance_exists(owner))
{
    _crit = is_crit ? max(1, owner.Miracle_Power / 100) : 1;
    var dist = scr_tile_distance_xy(xstart, ystart, x, y);
    var _sec_damage = 1 + (0.12 * dist);
    Blunt_Damage = 14 * ((owner.Magic_Power + owner.Geomantic_Power) / 100) * _sec_damage;
    Arcane_Damage = 7 * (1 + (owner.Geomantic_Power / 100)) * _sec_damage;
    _fullhp = false;
    
    if (instance_exists(target))
    {
        if (target.HP == target.max_hp)
            _fullhp = true;
    }
}

event_inherited();

if (!is_shield_block && instance_exists(owner) && instance_exists(target) && object_is_ancestor(target.object_index, o_enemy))
{
    var dist = scr_tile_distance_xy(xstart, ystart, x, y);
    
    if (scr_chance_value(((70 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) - target.Knockback_Resistance))
        scr_cast_knockback(id, target);
    
    if (scr_chance_value(((15 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) - target.Stun_Resistance))
        scr_effect_create(5918, (1 + (dist / 4)) * _crit, target, owner);
    else if (scr_chance_value(((25 * (owner.Magic_Power + owner.Geomantic_Power)) / 100) - target.Stun_Resistance))
        scr_effect_create(5920, (1 + (dist / 2)) * _crit, target, owner);
    
    if (target.isMiniboss)
    {
        if (_fullhp)
        {
            if (target.HP <= 0)
                scr_steam_achivment("I.C.B.M.");
        }
    }
}

event_user(1);
