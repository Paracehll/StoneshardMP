event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("2hmace")))
{
    if (object_is_ancestor(target.object_index, o_unit))
    {
        if (target.ArmorDurability < 50)
        {
            with (owner)
                Bodypart_Damage += 20;
        }
        else
        {
            with (owner)
                Armor_Damage += 35;
        }
    }
}
