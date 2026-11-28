var first = "5";
var last = "_01";
scr_npc_guard_choose_sprite(first, last, "s_guard");
spr_work = __asset_get_index(sprite_get_name(sprite_index) + "_sitting");

with (npc_target)
    npc_sprite = other.spr_work;

paramID = "Dungeon Guard Spear";
