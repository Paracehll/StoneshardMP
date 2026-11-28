with (owner)
{
    if (attack_result != "miss" && attack_result != "fumble" && attack_result != "fumbleBlock")
    {
        if (is_player())
        {
            scr_temp_effect_update(other.object_index, id, "Mainhand_Efficiency", 2, 2, 4);
            scr_temp_effect_update(other.object_index, id, "Offhand_Efficiency", 2, 2, 4);
        }
        else
        {
            scr_temp_effect_update(other.object_index, id, "Weapon_Damage", 2, 2, 4);
        }
    }
    else
    {
        other.is_success_hit = false;
    }
}
