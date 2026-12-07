event_inherited();

if (is_player(target))
    scr_psy_change("MoraleSituational", -2, "db_acid");

Magic_Power = 100;

with (target)
{
    __dsDebuggerMapClear(other.data);
    var dmg = round(4 + (min(0.02 * max_hp, 15) * (1 - (Fortitude / 100))));
    ds_map_add(other.data, "Caustic_Damage_Self", dmg);
    
    if (is_player())
    {
        if (other.duration > 4)
            scr_random_speech("debuffAcid");
        else
            scr_random_speech("debuffDOT");
    }
}

scr_morale_debuff(33, target, id);
effect_id = scr_onUnitEffectCreate(target, 518, -157, 0, 0, true);
