if (global.unit_inspect_id == id)
{
    scr_exploreMenuOpen(id);
    exit;
}

if (state == "KO" || keyboard_check(vk_shift))
    exit;

if (!global.attack_mode_on && !is_player_enemy)
{
    if (instance_exists(o_player))
    {
        if (!global.skill_activate)
        {
            if (!scr_is_cutscene())
            {
                if (is_allow_actions())
                {
                    if (can_press_gui() && o_floor_target.alarm[0] <= 0)
                    {
                        if (ds_list_empty(o_player.lock_turn))
                        {
                            with (o_player)
                                context_target_id = other.id;
                            
                            event_user(13);
                            
                            if (scr_isInFog(mouse_x, mouse_y, false))
                            {
                                with (o_player)
                                    context_target_id = -4;
                            }
                        }
                    }
                }
            }
        }
    }
}
else if (instance_exists(o_controller) && o_controller.can_fight)
{
    event_inherited();
    is_attack = false;
}
