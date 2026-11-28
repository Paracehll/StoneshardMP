event_inherited();

if (is_open)
{
    scr_temp_incr_atr("Damage_Received", -10, 1, owner, owner);
    var _body;
    
    if (!is_enemy_skill)
        _body = scr_body_get_weight();
    else
        _body = owner.Armor_Type;
    
    if (_body == "Medium")
    {
        if (!is_enemy_skill)
            scr_skill_category_change_KD(5832, 1);
        else
            scr_skill_category_change_KD_enemy(owner, -1, "armor");
    }
}
