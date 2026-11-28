function scr_contract_catacombs_Posters(arg0, arg1, arg2)
{
    if (arg0 == "init")
    {
        var boss = scr_choose_miniboss_type(arg2, "Vampire");
        scr_contract_target_add(arg1, true, "Dungeon");
        scr_contract_target_add(arg1, true, "contract_poster", 2);
        scr_contract_target_add(arg1, true, "Reward");
        ds_map_replace(arg1, "Boss_Type", boss);
        return boss;
    }
}
