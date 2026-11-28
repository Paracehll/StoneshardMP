event_inherited();

if (scr_is_weapon_type_any_hand(weapon) || !is_player(target))
{
    with (target)
    {
        if (!force_attack)
            scr_guiAnimation_ext(x, y, 623, 1, 1, 1, 16777215, 0);
    }
}
