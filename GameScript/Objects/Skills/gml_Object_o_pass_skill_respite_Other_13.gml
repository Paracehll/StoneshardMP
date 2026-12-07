event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("mace")))
{
    var _mp = -3 + owner.WIL;
    var _name = scr_actionsLogGetName(id);
    
    with (owner)
        scr_restore_mp(id, (_mp * max_mp) / 100, _name);
}
