event_inherited();

if (!global.pickOnlyHighlighted)
{
    if (!instance_exists(owner) || scr_is_cutscene() || !scr_check_keyboard_array(14))
        instance_destroy();
}
