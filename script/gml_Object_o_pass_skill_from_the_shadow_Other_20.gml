if (is_open && instance_exists(target))
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("dagger"))
    {
        if (!is_player(target))
        {
            if ((target.state != "attack" && target.state != "threat") || scr_instance_exists_in_list(5930, target.buffs))
            {
                with (owner)
                {
                    Weapon_Damage += 25;
                    Armor_Piercing += 25;
                }
            }
        }
    }
}
