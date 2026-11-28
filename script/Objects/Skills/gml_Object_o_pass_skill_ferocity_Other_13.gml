event_inherited();

if (!is_open)
    exit;

if (instance_exists(owner))
{
    if (scr_is_weapon_type_any_hand("axe") || is_enemy_skill)
    {
        if (!is_enemy_skill)
            scr_skill_category_change_KD(5814, 2);
        else
            scr_skill_category_change_KD_enemy(owner, -2, "axe");
        
        var _mp = -6 + owner.WIL;
        
        with (owner)
            scr_restore_mp(id, (_mp * max_mp) / 100, scr_actionsLogGetName(other.id));
    }
}
