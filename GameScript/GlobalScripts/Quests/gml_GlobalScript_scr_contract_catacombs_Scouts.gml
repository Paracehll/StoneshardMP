function scr_contract_catacombs_Scouts(arg0, arg1, arg2)
{
    if (arg0 == "init")
    {
        var _corpse_count = 4;
        var _npc_is_alive = false;
        
        if (scr_chance_value(global.contract_scouts_alive_npc_chance))
        {
            _npc_is_alive = true;
            ds_map_replace(arg1, "Save_NPC", "o_npc_guard_contract_scout");
            ds_map_replace(arg1, "NPC_Type", "o_npc_guard_contract_scout");
            ds_map_replace(arg1, "target_has_saved", false);
        }
        
        scr_contract_target_add(arg1, true, "Dungeon");
        scr_contract_target_add(arg1, true, "contract_seal", _corpse_count);
        scr_contract_target_add(arg1, true, "Reward");
        ds_map_replace(arg1, "Boss_Type", scr_choose_miniboss_type(arg2, "Vampire"));
        return _npc_is_alive ? "o_npc_guard_contract_scout" : undefined;
    }
}
