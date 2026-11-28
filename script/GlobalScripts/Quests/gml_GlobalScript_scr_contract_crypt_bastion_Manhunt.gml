function scr_contract_crypt_bastion_Manhunt(arg0, arg1, arg2)
{
    if (arg0 == "init")
    {
        var _target = scr_choose_miniboss_type(arg2, "Brigand");
        scr_contract_target_add(arg1, true, "Dungeon");
        scr_contract_target_add(arg1, true, "Boss");
        scr_contract_target_add(arg1, true, "Reward");
        ds_map_replace(arg1, "Boss_Type", _target);
        return _target;
    }
}
