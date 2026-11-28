if (instance_exists(owner))
{
    ds_map_replace(data, "Fire_Damage", (7 * (1 + (owner.Pyromantic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Hit_Chance", owner.Spell_Hit_Chance - 10);
}

event_inherited();
