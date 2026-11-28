event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("2hmace")))
{
    var _mp = math_round(10 + owner.WIL);
    
    with (owner)
    {
        if (scr_instance_exists_in_list(6085))
        {
            scr_restore_mp(id, (_mp * max_mp) / 100, scr_actionsLogGetName(other.id));
            
            if (scr_instance_exists_in_list(6084))
            {
                scr_skill_category_change_KD(5821, 4);
                scr_temp_effect_update(other.object_index, id, "Stun_Chance", 20, 3, 2);
            }
        }
    }
}
