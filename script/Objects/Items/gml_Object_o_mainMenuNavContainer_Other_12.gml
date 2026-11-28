event_user(14);
global.permadeathMode = false;
var _buttonsCount = 0;

with (scr_guiCreateInteractive(buttonsContainer, 4711, depth - 1, 0, buttonsOffset * _buttonsCount))
{
    event = 7;
    text = ds_list_find_value(global.button_hover, 81);
    drawHover = true;
    hoverPlacementsArray = [0, 1, -5, 0];
    simpleHoverText = ds_list_find_value(global.button_hover, 84);
}

_buttonsCount++;

with (scr_guiCreateInteractive(buttonsContainer, 4711, depth - 1, 0, buttonsOffset * _buttonsCount))
{
    event = 8;
    text = ds_list_find_value(global.button_hover, 82);
    drawHover = true;
    hoverPlacementsArray = [0, 1, -5, 0];
    simpleHoverText = ds_list_find_value(global.button_hover, 85);
}

_buttonsCount++;
permadeathCheckbox = scr_guiCreateInteractive(buttonsContainer, 6813, depth - 1);

with (permadeathCheckbox)
{
    textColor = make_colour_rgb(157, 154, 154);
    event_user(14);
    scr_guiLayoutOffsetUpdate(id, -image_xscale / 2, (other.buttonsOffset * _buttonsCount) - (image_yscale / 2));
    drawHover = true;
    hoverPlacementsArray = [0, 1, -(((other.buttonWidth - image_xscale) / 2) + 5), 0];
    simpleHoverText = ds_list_find_value(global.button_hover, 86);
}

_buttonsCount++;
backButton = scr_guiCreateInteractive(buttonsContainer, 4711, depth - 1, 0, buttonsOffset * _buttonsCount);

with (backButton)
{
    event = 11;
    text = ds_list_find_value(global.button_hover, 17);
}

scr_escapeButtonListAdd(backButton, 11);
_buttonsCount++;
