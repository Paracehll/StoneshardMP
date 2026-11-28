event_inherited();

if (instance_exists(owner))
{
    if (Rage_Scale < 100)
    {
        Rage_Scale += (((owner.max_hp - owner.HP) / (owner.max_hp / 100)) * 1.5);
        event_user(3);
    }
}
