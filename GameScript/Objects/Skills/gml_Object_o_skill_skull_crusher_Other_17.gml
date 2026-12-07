var _is_owner = instance_exists(owner);

if (_is_owner)
{
    ds_map_replace(data, "Stun_Chance", math_round(10 + (2 * owner.STR) + (2 * owner.PRC)));
    ds_map_replace(data, "Bodypart_Damage", math_round(5 + owner.PRC + owner.AGL));
}

event_inherited();

if (_is_owner && scr_instance_exists_in_list(6084, owner.buffs))
    range++;
