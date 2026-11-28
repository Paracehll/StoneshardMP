id_name = "brynn_guard_common_SW_13_work";
target_array = [156611, 156611, 156611, 156611];
var first = choose("1", "2", "3", "4", "5", "6");
var last = "_02";
scr_npc_guard_choose_sprite(first, last, "s_cguard");
spr_work = __asset_get_index(sprite_get_name(sprite_index) + "_idle3");
paramID = "Brynn Guard Sword";
