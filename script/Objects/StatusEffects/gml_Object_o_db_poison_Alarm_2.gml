event_inherited();

if (is_player(target))
    scr_psy_change("MoraleSituational", -2, "db_poison");

with (target)
{
    __dsDebuggerMapClear(other.data);
    var dmg = round(min(1 + (0.03 * max_hp), 10) * (1 - (Fortitude / 100)));
    
    if (object_is_ancestor(object_index, o_bird_parent))
        dmg /= 2;
    
    ds_map_add(other.data, "Poison_Damage_Self", dmg);
    ds_map_add(other.data, "Toxicity_Change", 1);
    
    if (is_player())
    {
        scr_random_speech("debuffDOT");
        
        with (other.id)
        {
            if (!is_load && instance_exists(o_pass_skill_adaptability) && o_pass_skill_adaptability.is_open)
                duration -= math_round(duration * 0.5);
        }
    }
}

if (!is_load)
    scr_characterBuffReceived("poison");

scr_morale_debuff(15, target, id);
