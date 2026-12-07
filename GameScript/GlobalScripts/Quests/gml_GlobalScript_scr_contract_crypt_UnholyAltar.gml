function scr_contract_crypt_UnholyAltar(arg0, arg1, arg2)
{
    if (arg0 == "init")
    {
        var _target = object_get_name(o_crypt_contractAltar);
        scr_contract_target_add(arg1, true, "Dungeon");
        scr_contract_target_add(arg1, true, _target);
        scr_contract_target_add(arg1, true, "enemy", 3);
        scr_contract_target_add(arg1, true, "Reward");
        ds_map_replace(arg1, "Boss_Type", scr_choose_miniboss_type(arg2, "Undead"));
        return "";
    }
}
