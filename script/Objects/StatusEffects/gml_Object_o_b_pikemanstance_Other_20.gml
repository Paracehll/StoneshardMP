if (instance_exists(target))
{
    if (!target.force_attack)
    {
        if (weapon == "" || scr_is_weapon_type_any_hand(weapon) || !is_player(target))
        {
            stage -= 1;
            event_user(5);
            
            with (owner)
            {
                if (!force_attack)
                    scr_guiAnimation_ext(x, y, 1133, 1, 1);
            }
        }
    }
}
