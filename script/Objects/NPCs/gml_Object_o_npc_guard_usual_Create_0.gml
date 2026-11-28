var first = string(choose(1, 2, 3, 4, 5, 6, 7));
var last = choose("_01", "_02", "_03");

if (last == "_03")
    paramID = "Village Guard Sword";

event_inherited();
scr_npc_guard_choose_sprite(first, last, "s_guard");
