event_inherited();
scr_atr_add_simple("SkillsOpened", 0);
scr_perkTriggerAdd(UnknownEnum.Value_11, function(arg0, arg1, arg2, arg3, arg4)
{
    if (arg3 == "RoadEncounter")
        exit;
    
    if (scr_atr("Received_XP") < 120)
        scr_atr_incr_simple("Received_XP", 0.4);
    
    if (scr_atr("Fatigue_Gain") < 20)
        scr_atr_incr_simple("Fatigue_Gain", 0.4);
    
    scr_effect_create(6057, 599 + (600 * (arg2 == "Dungeon")));
    
    with (o_player)
    {
        if (!in_battle && scr_atr("classKey") == "Dervish")
            scr_random_speech("newLocationMahir");
    }
});
scr_perkTriggerAdd(UnknownEnum.Value_14, function(arg0)
{
    with (arg0)
    {
        if (!instance_is(self, 5808))
            break;
        
        var _branchName = object_get_name(object_index);
        var _branch_is_open = scr_atr(_branchName);
        
        if (__is_undefined(_branch_is_open) && scr_atr("SkillsOpened") < 5)
        {
            if (categorySkillsOpenNonStart == 6)
            {
                scr_atr_incr("SP", 1);
                scr_atr_incr("SkillsOpened", 1);
                scr_atr_add_simple(_branchName, 1);
            }
        }
    }
});

enum UnknownEnum
{
    Value_11 = 11,
    Value_14 = 14
}
