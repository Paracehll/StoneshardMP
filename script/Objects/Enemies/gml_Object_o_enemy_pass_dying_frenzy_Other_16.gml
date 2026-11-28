event_inherited();

if (instance_exists(owner))
{
    if (owner.HP < (0.33 * owner.max_hp))
    {
        scr_temp_incr_atr("Pain_Limit", -50, 1, owner, owner);
        scr_temp_incr_atr("Damage_Received", -25, 1, owner, owner);
        scr_temp_incr_atr("Weapon_Damage", 25, 1, owner, owner);
    }
}
