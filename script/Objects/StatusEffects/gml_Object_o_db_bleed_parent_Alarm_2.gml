if (instance_exists(target))
{
    if (object_is_ancestor(target.object_index, o_skeleton) || object_is_ancestor(target.object_index, o_Specter) || (global.playerGodMode && is_player(target)))
    {
        instance_destroy();
        exit;
    }
}

event_inherited();
var _bodypartNameKey = scr_unit_wound_get_name(target, string_replace(object_get_name(object_index), "o_db_bleed_", ""));

if (_bodypartNameKey != "N/A")
{
    actionsLogBodypart = scr_actionsLogGetWord(_bodypartNameKey);
    name += (scr_actionsLogGetSpace() + scr_actionsLogGetSymbol("openRoundBracket") + scr_stringCapitalize(actionsLogBodypart, true) + scr_actionsLogGetSymbol("closeRoundBracket"));
}
else
{
    actionsLogType += "Object";
}

if (!is_load)
{
    var _target = target;
    
    with (o_enemy_pass_blood_scent)
    {
        with (owner)
        {
            if (state != "attack" && state != "npc combat")
            {
                var _distance = scr_tile_distance(_target, id);
                
                if (_distance <= 15 && scr_array_contains(combat_array, _target.faction_key))
                {
                    noise_x = _target.x div 26;
                    noise_y = _target.y div 26;
                    fsm_search_duration = _distance;
                    scr_stateSearch();
                }
            }
        }
    }
}

with (o_b_leech_parent)
{
    if (target == other.target)
    {
        if (id_name == other.id_name)
            instance_destroy();
    }
}

if (is_player(target))
    scr_psy_change("MoraleSituational", -2, "bleed");

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Healing_Received", -10);
    ds_map_add(other.data, "MP_Restoration", -2.5);
    ds_map_add(other.data, "Cooldown_Reduction", 10);
    other.bleeding_damage = math_round(max(1, (3 + (0.01 * max_hp)) * (1 - (Fortitude / 100))));
    ds_map_add(other.data, "Pure_Damage_Self", other.bleeding_damage);
    
    with (scr_instance_exists_in_list(5935))
        duration++;
}

event_user(5);
scr_morale_debuff(15, target, id);
