if (!instance_exists(owner))
    exit;

event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("2hsword")))
{
    scr_temp_effect_update(object_index, owner.id, "Skills_Energy_Cost", -10, 2 + is_enemy_skill, 2);
    scr_restore_mp(owner.id, ((-6 + owner.WIL) * owner.max_mp) / 100, scr_actionsLogGetName(id));
}
