event_inherited();

if (!global.pickOnlyHighlighted)
{
    if (!instance_exists(owner) || scr_is_cutscene() || (!owner.in_focus && !scr_check_keyboard_array(14)))
        instance_destroy();
}
