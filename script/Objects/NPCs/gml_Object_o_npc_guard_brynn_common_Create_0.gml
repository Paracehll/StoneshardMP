var first = string(choose(1, 2, 3, 4, 5, 6, 7));
var last = choose("_01", "_02");

if (last == "_02")
    paramID = "Brynn Guard Sword";

event_inherited();
scr_npc_guard_choose_sprite(first, last, "s_cguard");
time_period_morning = do_patrolling;
time_period_day = do_patrolling;
time_period_evening = do_patrolling;
time_period_night = do_patrolling;
chat = false;
can_trade_array = [0, 0, 0, 0];
