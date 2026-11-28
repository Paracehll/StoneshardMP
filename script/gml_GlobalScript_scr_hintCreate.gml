function scr_hintCreate(arg0, arg1, arg2, arg3 = -4, arg4 = -4, arg5 = false, arg6 = 0, arg7 = 1, arg8 = true, arg9 = -4, arg10 = -4, arg11 = -4)
{
    with (o_hint)
        event_user(15);
    
    if (!global.show_hints)
        return -4;
    
    __show_debug_message(arg2);
    __show_debug_message("x: " + string(arg0) + " | " + "y: " + string(arg1) + " | " + "type: " + string(arg2) + " | " + "part: " + string(arg3) + " | " + "script: " + string(script_get_name(arg4)) + " | " + "checkbox: " + string(arg5) + " | " + "originX: " + string(arg6) + " | " + "originY: " + string(arg7) + " | " + "drawTitle: " + string(arg8) + " | " + "textTop: " + string(arg9) + " | " + "textBottom: " + string(arg10));
    var _hint = scr_guiCreateContainer(global.guiBaseContainerVisible, 6768);
    
    with (_hint)
    {
        if (arg8)
        {
            var _title = scr_hintGetTitle(arg2);
            
            if (!__is_undefined(_title))
            {
                title = _title;
                titleHeight = scr_stringGetHeightExt(title, contentWidth, global.f_digits);
                contentHeight += (titleHeight + lineHeight);
            }
        }
        
        if (arg9 != -4)
        {
            textTop = scr_guiCreateSimple(id, arg9, depth - 1);
            
            with (textTop)
                event_user(0);
            
            scr_guiLayoutOffsetUpdate(textTop, contentSpaceWidth + ((contentWidth - textTop.guiWidth) / 2), contentSpaceHeight + contentHeight);
            contentHeight += (textTop.guiHeight + textSpace);
        }
        
        var _description = scr_hintGetDescription(arg2, arg3);
        scr_colorTextCreate(descriptionTextMap, _description, 16777215, contentWidth);
        contentHeight += ds_map_find_value(descriptionTextMap, "height");
        
        if (arg10 != -4)
        {
            textBottom = scr_guiCreateSimple(id, textBottom, depth - 1);
            
            with (textBottom)
                event_user(0);
            
            scr_guiLayoutOffsetUpdate(textBottom, contentSpaceWidth + ((contentWidth - textBottom.guiWidth) / 2), contentSpaceHeight + contentHeight + textSpace);
            contentHeight += (textBottom.guiHeight + textSpace);
        }
        
        if (arg5)
        {
            checkbox = scr_guiCreateCheckbox(id, 6807, depth - 1);
            
            with (checkbox)
            {
                scr_guiLayoutOffsetUpdate(id, (other.guiWidth / 2) - (image_xscale / 2), other.contentSpaceHeight + other.contentHeight + other.checkboxSpace);
                other.contentHeight += (other.checkboxSpace + image_yscale);
                
                if (arg4)
                    other.contentHeight += other.checkboxSpace;
                else
                    other.contentHeight += max(0, other.checkboxSpace - other.spaceHeight);
            }
        }
        
        if (arg4)
        {
            buttonContinue = scr_guiCreateInteractive(id, 6771, depth - 1);
            
            with (buttonContinue)
            {
                script = arg4;
                scr_guiLayoutOffsetUpdate(id, other.guiWidth / 2, other.contentSpaceHeight + other.contentHeight + (!arg5 * other.continueSpace) + (sprite_height / 2));
                other.contentHeight += ((!arg5 * other.continueSpace) + sprite_height + max(0, other.continueSpace - other.spaceHeight));
            }
        }
        else
        {
            buttonClose = scr_guiCreateInteractive(id, 6846, depth - 1, guiWidth);
            
            with (buttonClose)
                scr_buttonSpriteDataUpdate(7030);
            
            scr_escapeButtonListAdd();
        }
        
        guiHeight = contentHeight + (contentSpaceHeight * 2);
        image_xscale = guiWidth;
        image_yscale = guiHeight;
        
        if (arg6 == 2)
            arg0 -= guiWidth;
        else if (arg6 == 1 || arg6 == 1)
            arg0 -= (guiWidth / 2);
        
        if (arg7 == 2)
            arg1 -= guiHeight;
        else if (arg7 == 1 || arg7 == 1)
            arg1 -= (guiHeight / 2);
        
        arg0 = clamp(arg0, 0, global.cameraWidth - guiWidth);
        arg1 = clamp(arg1, 0, global.cameraHeight - guiHeight);
        scr_guiSizeUpdate(id, guiWidth, guiHeight);
        scr_guiLayoutOffsetUpdate(id, arg0, arg1);
        type = arg2;
        part = arg3;
        destroyMethod = arg11;
    }
    
    return _hint;
}

function scr_hintOneTime(arg0, arg1 = 1, arg2 = -4)
{
    if (!scr_dialogue_complete(arg0))
    {
        scr_dialogue_complete(arg0, true);
        scr_hintCreate(50, global.cameraHeight / 2, arg0, arg1, arg2);
    }
}
