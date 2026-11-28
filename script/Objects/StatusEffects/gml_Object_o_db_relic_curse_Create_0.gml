event_inherited();
atr = -4;
param = -4;
stage = 0;
max_stage = 13;
have_duration = false;
duration = -1;
draw_duration = false;
stage_restore = true;
scr_buff_atr();

duration_change = function()
{
    if (global.floor_counter == 0)
    {
        if (duration == -1)
            duration = 5760;
        
        have_duration = true;
        draw_duration = true;
    }
    else if (scr_contract_exists("catacombs_Relic"))
    {
        duration = -1;
        have_duration = false;
        draw_duration = false;
    }
};
