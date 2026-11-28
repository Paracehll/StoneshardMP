event_inherited();

if (is_open)
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("2haxe"))
    {
        if (target.HP >= (target.max_hp * 0.5))
        {
            with (owner)
            {
                Bodypart_Damage += 15;
                Hit_Chance += 4;
            }
        }
        else
        {
            with (owner)
            {
                Weapon_Damage += 10;
                FMB -= 4;
            }
        }
    }
}
