function scr_npc_lines_guard_crime_shield_1()
{
    var _owner = scr_glmap_getOwnerLocation();
    var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
    scr_globalFraction(_faction, "Crime_State", 2);
    scr_globalFractionSetCrime(_faction, scr_globalFraction(_faction, "Crime Status") + 14, 0, 0, "violation");
    scr_close_dialog();
    
    with (owner)
        scr_npc_transition_to_enemy();
}

function scr_npc_lines_guard_crime_shield_2()
{
    var _owner = scr_glmap_getOwnerLocation();
    var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
    scr_globalFraction(_faction, "Crime_State", 2);
    scr_globalFractionSetCrime(_faction, scr_globalFraction(_faction, "Crime Status") + 14, -3000, 0, "violation");
    
    with (owner)
    {
        scr_npc_transition_to_enemy();
        scr_stateAttackAbs(true);
    }
    
    scr_close_dialog();
}

function scr_npc_lines_guard_crime_shield_3()
{
    var _owner = scr_glmap_getOwnerLocation();
    var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
    scr_globalFractionSetCrime(_faction, scr_globalFraction(_faction, "Crime Status") + 3, 0, 0, "violation");
    
    with (o_weapon_slot_parent)
    {
        with (children)
        {
            if (ds_map_find_value(data, "idName") == "Heater Shield B")
                scr_item_destroy();
        }
    }
    
    scr_villageTeleportToJail();
    scr_close_dialog();
}
