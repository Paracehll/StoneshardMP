var _damage = math_round(1.5 * owner.PRC);
var _armor_piercing = math_round(owner.STR + owner.AGL);
var _stage = 0;

with (o_skill_aoe_zone)
{
    if (main_owner == other.owner)
    {
        var _enemy = scr_tile_get_instance(x, y, 0, 0);
        
        with (_enemy)
        {
            if (object_is_ancestor(object_index, o_enemy))
            {
                with (o_wound)
                {
                    if (target == other.id)
                        _stage += form;
                }
            }
        }
    }
}

with (owner)
{
    Weapon_Damage += (_damage * _stage);
    Armor_Piercing += (_armor_piercing * _stage);
    Knockback_Chance -= 200;
}
