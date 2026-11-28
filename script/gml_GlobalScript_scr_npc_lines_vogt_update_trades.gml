function scr_npc_lines_vogt_update_trades()
{
    var _target = id;
    
    with (_target)
    {
        if ((instance_is(self, 6557) && scr_vogt_tailor_trade_check()) || (instance_is(self, 2529) && scr_vogt_carpenter_trade_check()) || (instance_is(self, 508) && scr_vogt_smith_trade_check()))
            can_trade_array = [0, 0, 1, 1];
        else
            can_trade_array = [0, 0, 0, 0];
    }
}

function scr_npc_lines_vogt_check_letter()
{
    return scr_instance_exists_item(2570);
}
