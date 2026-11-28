function scr_introVogtTailorBribe_check()
{
    if (scr_quest_get_active("VogtTailorBribe") && o_player.gold >= 500)
        return true;
    
    return false;
}

function scr_vogt_tailor_trade_check()
{
    if (room == r_Brynn_SW)
        return false;
    
    if (scr_quest_get_complete("VogtTailorBribe"))
        return true;
    
    return false;
}

function scr_vogt_room_check()
{
    if (room != r_Brynn_SW)
        scr_trade_open();
    
    return false;
}

function scr_VogtTailorBribe_complete()
{
    scr_quest_next_target("VogtTailorBribe");
    var _amount = 500;
    scr_gold_write_off(_amount, -4, false);
    scr_characterGoldSpend("spentDialogues", _amount);
}

function scr_VogtTailorBribe_start_quest()
{
    if (scr_quest_get_started("VogtTailorBribe"))
        exit;
    
    scr_quest_start("VogtTailorBribe");
    scr_quest_set_progress("VogtTailorBribe", "VogtTailorBribe_Find", 0);
}
