event_inherited();

if (instance_exists(owner))
{
    if (!scr_instance_exists_in_list(3758, owner.buffs) && Rage_Scale >= 100)
    {
        scr_effect_create(3758, 1, owner, owner);
        Rage_Scale = 100;
    }
}
