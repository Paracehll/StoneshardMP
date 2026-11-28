var _is_player = is_player(target);

if (_is_player)
{
    scr_temp_incr_atr("Mainhand_Efficiency", 5, 3);
    scr_temp_incr_atr("Offhand_Efficiency", 5, 3);
}

scr_temp_incr_atr("CTA", 10, 3, target, target);

with (target)
{
    scr_block_restore(0.25);
    var _kd = math_round(scr_percent_hp(0.25));
    
    if (_is_player)
    {
        scr_skill_category_change_KD(5808, 1, -4, "", "Attack");
        scr_skill_category_change_KD(5833);
        scr_skill_change_KD(6600, -_kd);
    }
    else
    {
        scr_skill_category_change_KD_enemy(id, -1, "", -4, "Attack");
        scr_skill_change_KD_enemy("Deflect", -_kd);
    }
}
