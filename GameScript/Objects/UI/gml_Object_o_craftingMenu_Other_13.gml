with (craftButton)
{
    if (other.canCraft)
    {
        is_activate = true;
        is_deactivate = false;
    }
    else
    {
        scr_guiInteractiveEventPerform(id, 1);
        is_activate = false;
        is_deactivate = true;
    }
}
