event_inherited();
ai_script = scr_blank;
state_blank = "work";
Unbreakable = true;
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "H1", "H1", "H1", "H1");
state = "work";

do_sleep_amimation = function()
{
    state = "work";
    is_life = false;
    image_speed = 1;
    
    if (instance_exists(move_target) && move_target.is_teleport)
        scr_npc_teleport_to_work(move_target);
};

ko_sprite = sprite_index;
time_period_morning = do_sleep_amimation;
time_period_day = do_sleep_amimation;
time_period_evening = do_sleep_amimation;
time_period_night = do_sleep_amimation;
myfloor = "H1";
occupation = "patient";
idle_state = false;
can_broke = false;
can_trade_array = [0, 0, 0, 0];
trade_tags = "aldor common";
can_talk = false;
scr_set_hl();
has_idle_state = false;
is_simple = true;
