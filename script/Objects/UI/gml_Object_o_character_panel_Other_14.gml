if (global.characterMenuTabPrevious != -1)
{
    with (o_charbutton)
    {
        if (index == global.characterMenuTabPrevious)
        {
            image_index = 0;
            is_activate = true;
            break;
        }
    }
    
    with (scrollbar)
        global.characterMenuScrolledHeightArray[global.characterMenuTabPrevious] = scrolledHeight;
    
    global.characterMenuTabPrevious = -1;
}
