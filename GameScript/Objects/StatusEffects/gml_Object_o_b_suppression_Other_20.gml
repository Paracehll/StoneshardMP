if (!is_player(target) || scr_is_weapon_type_shooting())
{
    event_inherited();
    
    with (target)
    {
        if (!force_attack)
            scr_guiAnimation_ext(x, y, 756, 1, 1, 1, 16777215, 0);
    }
}
