event_inherited();

if (is_open)
{
    if (instance_exists(target) && !is_skill && scr_instance_exists_in_list(5910, target.buffs))
    {
        with (owner)
        {
            Weapon_Damage += 20;
            CRT += 5;
        }
    }
}
