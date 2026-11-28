function scr_contract_bastion_HostageRottenWillow(arg0, arg1, arg2)
{
    if (arg0 == "init")
    {
        var _boss = scr_choose_miniboss_type(arg2, "Brigand");
        var _npc = choose("o_npc_willow_bodyguard01", "o_npc_willow_bodyguard02", "o_npc_willow_bodyguard03");
        scr_contract_target_add(arg1, true, "Dungeon");
        scr_contract_target_add(arg1, true, _npc);
        scr_contract_target_add(arg1, true, _npc);
        scr_contract_target_add(arg1, true, "Reward");
        ds_map_replace(arg1, "Save_NPC", _npc);
        ds_map_replace(arg1, "Boss_Type", _boss);
        ds_map_replace(arg1, "Content_Type", _npc);
        return _npc;
    }
}
