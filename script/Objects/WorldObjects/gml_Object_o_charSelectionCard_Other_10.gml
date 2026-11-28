var _dlc = dlc;
var _dlcRequired = dlcRequired;
var _perksTextArray = perksTextArray;
var _tiersNamesArray = tiersNamesArray;
var _description = description;
global.player_class = classObject;

with (o_charSelection)
{
    with (buttonDLC)
    {
        dlc = _dlc;
        dlcRequired = _dlcRequired;
        event_perform(ev_step, ev_step_end);
    }
    
    with (buttonAccept)
    {
        dlc = _dlc;
        dlcRequired = _dlcRequired;
        event_perform(ev_step, ev_step_end);
    }
    
    instance_destroy(o_character_attribute);
    scr_character_attributes_create(rightContainerX + 134, adaptiveOffsetY, 141, depth - 4, false, other.attributeValuesArray);
    
    if (is_array(_perksTextArray))
    {
        var _perkTextArray = _perksTextArray[0];
        var _perkName = _perkTextArray[0];
        var _perkDescription = _perkTextArray[1];
        
        with (perk)
        {
            text = _perkName;
            simpleHoverText = _perkDescription;
            guiVisibility = true;
            scr_guiVisibleUpdate(id, guiVisibility);
        }
    }
    else
    {
        with (perk)
        {
            guiVisibility = false;
            scr_guiVisibleUpdate(id, guiVisibility);
        }
    }
    
    mask.selectedCard = other.id;
    
    with (descriptionRender)
    {
        guiVisibility = true;
        scr_guiVisibleUpdate(id, true);
        tiersNamesArray = _tiersNamesArray;
        description = _description;
        event_user(0);
    }
    
    with (rightScrollbar)
        reset = true;
}
