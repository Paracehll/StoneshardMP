event_inherited();

if (is_enemy_skill || scr_is_weapon_type_any_hand("spear"))
{
    if (scr_instance_exists_in_list(5922, target.buffs) || scr_instance_exists_in_list(5926, target.buffs))
    {
        with (owner)
        {
            Bodypart_Damage += 15;
            Armor_Piercing += 10;
        }
    }
}
