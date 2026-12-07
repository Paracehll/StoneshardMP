function scr_introVogtSmith_check()
{
    if (scr_instance_exists_item(2570))
    {
        if (!scr_quest_get_complete("VogtSmithBribe"))
            return true;
    }
    
    return false;
}

function scr_introVogtSmithWine_pc_check()
{
    if (scr_quest_get_started("VogtSmithBribe"))
        return scr_instance_exists_item(5215, "count", false, UnknownEnum.Value_16) >= 3;
    
    return false;
}

function scr_vogt_smith_trade_check()
{
    if (room != r_Brynn_SW && scr_quest_get_complete("VogtSmithBribe"))
        return true;
    
    return false;
}

function scr_vogt_smith_check_room()
{
    if (room != r_Brynn_SW)
        return true;
    
    return false;
}

function scr_VogtSmithBribe_complete()
{
    scr_quest_set_progress("VogtSmithBribe", "VogtSmithBribe_Find", 1);
    scr_quest_set_progress("VogtSmithBribe", "VogtSmithBribe_Reward", 0);
    var _count = 0;
    
    with (o_inv_wine2)
    {
        if (charge >= max_charge)
        {
            scr_item_destroy();
            
            if (++_count >= 3)
                break;
        }
    }
}

function scr_VogtSmithBribe_start_quest()
{
    if (scr_quest_get_started("VogtSmithBribe"))
        exit;
    
    scr_quest_start("VogtSmithBribe");
    scr_quest_set_progress("VogtSmithBribe", "VogtSmithBribe_Find", 0);
}

enum UnknownEnum
{
    Value_16 = 16
}
