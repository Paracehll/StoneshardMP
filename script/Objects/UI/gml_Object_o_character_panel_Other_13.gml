event_user(4);

with (o_charbutton)
{
    if (index == global.characterMenuTab)
    {
        is_activate = false;
        hoverID = scr_hoverDestroy(hoverID, false);
        image_index = 2;
    }
    else
    {
        is_activate = true;
        image_index = 0;
    }
}

with (bottomContainer)
{
    event = global.characterMenuTab;
    event_user(10);
}

with (scrollbar)
{
    resetOffset = global.characterMenuScrolledHeightArray[global.characterMenuTab];
    reset = true;
}
