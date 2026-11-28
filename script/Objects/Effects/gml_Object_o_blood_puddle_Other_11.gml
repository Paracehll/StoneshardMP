Unholy_Damage = 6;
Caustic_Damage = 6;
Bodypart_Target = choose("rlegs", "legs");

if (instance_exists(target))
{
    if (target.subfaction_key != "Vampire" && target.subfaction_key != "Undead")
    {
        event_inherited();
        
        with (target)
            scr_temp_incr_atr("Unholy_Resistance", -6, 13);
    }
    else if (target.subfaction_key == "Vampire")
    {
        var _name = scr_actionsLogGetName(id);
        scr_restore_hp(target, 0.03 * target.max_hp, _name);
        scr_restore_mp(target, 0.03 * target.max_mp, _name);
    }
}
