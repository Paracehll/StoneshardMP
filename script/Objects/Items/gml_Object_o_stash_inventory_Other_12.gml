if (active)
{
    __show_debug_message("o_stash_inventory event_user(2) and event_user(3)");
    active = false;
    scr_adaptiveMenusPositionUpdate();
    scr_escapeButtonListRemove();
    event_user(3);
    instance_destroy();
}
