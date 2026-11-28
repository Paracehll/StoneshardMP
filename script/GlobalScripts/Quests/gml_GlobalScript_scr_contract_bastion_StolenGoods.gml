function scr_contract_bastion_StolenGoods(arg0, arg1, arg2)
{
    if (arg0 == "init")
    {
        var boss = scr_choose_miniboss_type(arg2, "Brigand");
        var _item = choose("contract_tools", "contract_church", "contract_materials");
        scr_contract_target_add(arg1, true, "Dungeon");
        scr_contract_target_add(arg1, true, "key_warehouse", 3);
        scr_contract_target_add(arg1, true, "o_door_ContractBastion_3lock", 3);
        scr_contract_target_add(arg1, true, _item, 1);
        scr_contract_target_add(arg1, true, "Reward");
        ds_map_replace(arg1, "Boss_Type", boss);
        ds_map_replace(arg1, "Contract_Loot", _item);
        return boss;
    }
}
