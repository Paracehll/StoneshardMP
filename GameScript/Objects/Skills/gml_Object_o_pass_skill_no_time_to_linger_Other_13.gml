event_inherited();

with (target)
{
    if (scr_instance_exists_in_list(5920) || scr_instance_exists_in_list(5918) || scr_instance_exists_in_list(5930) || scr_instance_exists_in_list(6043) || scr_instance_exists_in_list(5922) || scr_instance_exists_in_list(5917))
    {
        with (other.owner)
            Weapon_Damage += 75;
    }
}
