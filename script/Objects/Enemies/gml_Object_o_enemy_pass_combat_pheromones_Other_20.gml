event_inherited();

if (instance_exists(target) && instance_exists(owner))
{
    if (scr_instance_exists_in_list(5913, target.buffs) || scr_instance_exists_in_list(5911, target.buffs))
    {
        with (owner)
        {
            bHit_Chance += 10;
            Lifesteal += 15;
            Weapon_Damage += 20;
        }
    }
}
