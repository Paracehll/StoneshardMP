event_inherited();

if (scr_is_cutscene())
    exit;

var _crossbow_is_armed = scr_crossbow_is_armed();
isShootingMode = (scr_is_weapon_type_shooting() && scr_is_ammo_exist()) || ((_crossbow_is_armed == 0 && scr_check_hand_slot(4780, "bolt")) || scr_check_hand_slot(4778, "bolt")) || _crossbow_is_armed == 1;
sprite_index = isShootingMode ? s_spec3 : s_spec4;
