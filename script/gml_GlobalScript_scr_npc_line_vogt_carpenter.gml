function scr_introVogtCarpenter_check()
{
    if (scr_instance_exists_item(2570) && !scr_quest_get_started("VogtCarpenterBribe"))
        return true;
    
    return false;
}

function scr_vogt_carpenter_trade_check()
{
    if (room != r_Brynn_SW && scr_quest_get_complete("VogtCarpenterBribe"))
        return true;
    
    return false;
}

function scr_VogtCarpenterBribe_check()
{
    if (scr_quest_get_started("VogtCarpenterBribe") && !scr_quest_get_progress("VogtCarpenterBribe", "VogtCarpenterBribe_Find"))
    {
        if (scr_instance_exists_item(5129) >= 1)
            return true;
    }
    
    return false;
}

function scr_VogtCarpenterBribe_complete()
{
    scr_quest_next_target("VogtCarpenterBribe");
    scr_delete_item(5129);
    
    if (room != r_Brynn_SW)
        scr_trade_open();
    else
        scr_close_dialog();
}
