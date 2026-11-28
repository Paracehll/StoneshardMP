var _previousModificatorID = modificatorID;

if (instance_exists(o_player))
{
    with (o_player)
    {
        var _modificatorObjectsArrayLength = array_length(other.modificatorObjectsArray);
        
        for (var _i = 0; _i < _modificatorObjectsArrayLength; _i++)
        {
            other.modificatorID = scr_instance_exists_in_list(other.modificatorObjectsArray[_i]);
            
            if (other.modificatorID)
                break;
        }
    }
}
else
{
    modificatorID = -4;
}

var _guiVisibility = false;

if (modificatorID)
{
    with (modificatorID)
    {
        other.white_col = white_col;
        other.shine = shine;
        other.draw_duration = draw_duration;
        other.duration = duration;
        other.image_xscale = image_xscale;
        other.image_yscale = image_yscale;
        other.image_alpha = image_alpha;
        _guiVisibility = guiVisibility;
    }
}
else
{
    _guiVisibility = false;
}

if (_guiVisibility)
{
    if (!guiVisibility)
    {
        guiVisibility = true;
        scr_guiVisibleUpdate(id, true);
        scr_guiInteractiveEventUpdate(id, 15);
        scr_guiSizeUpdate(id, sprite_get_width(sprite_index), sprite_get_height(sprite_index), false);
        scr_guiContainerRebuild(guiParent);
        scr_guiContainerUpdate(guiParent);
    }
}
else if (guiVisibility)
{
    guiVisibility = false;
    scr_guiVisibleUpdate(id, false);
    scr_guiSizeUpdate(id, 0, 0, false);
    scr_guiInteractiveEventUpdate(id, -4);
    hoverID = scr_hoverDestroy(hoverID, false);
    scr_guiContainerRebuild(guiParent);
    scr_guiContainerUpdate(guiParent);
    
    if (_previousModificatorID != modificatorID)
    {
        with (instance_create_depth(x, y, depth, o_BuffEffectDestroyer))
        {
            owner = other.id;
            sprite_index = other.sprite_index;
        }
    }
}
