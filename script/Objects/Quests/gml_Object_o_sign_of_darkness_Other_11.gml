Unholy_Damage = 0;

if (instance_exists(owner))
{
    var _unholy_damage = 9;
    
    with (target)
    {
        if (typeID == "vampire" || typeID == "undead")
        {
            scr_temp_incr_atr("FMB", -33, 1, id, id);
            scr_temp_incr_atr("MP_Restoration", 33, 1, id, id);
            scr_temp_incr_atr("CRT", 9, 1, id, id);
        }
        else
        {
            other.Unholy_Damage = _unholy_damage;
        }
    }
}

Bodypart_Target = choose("rlegs", "legs");
event_inherited();

if (damage_done > 0)
    scr_restore_mp(owner, damage_done, scr_actionsLogGetName(id));

var _owner = owner;

with (target)
{
    with (instance_create_depth(other.x, other.y, 0, o_signofdarkness_impact))
        owner = _owner;
}
