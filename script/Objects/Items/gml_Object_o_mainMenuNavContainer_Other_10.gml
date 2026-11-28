event_user(14);
var _alpha = 1;
var _alarm = -1;

if (!instance_exists(o_logo))
{
    _alpha = 0;
    _alarm = 5;
    
    with (scr_guiCreateSimple(id, 4712, depth - 1, logoX, logoY))
        image_alpha = _alpha;
}

var _buttonsCount = 0;

with (scr_guiCreateInteractive(buttonsContainer, 4711, depth - 1, 0, buttonsOffset * _buttonsCount))
{
    image_alpha = _alpha;
    alarm[1] = _alarm;
    event = 0;
    text = ds_list_find_value(global.button_hover, 13);
}

_buttonsCount++;

with (scr_guiCreateInteractive(buttonsContainer, 4711, depth - 1, 0, buttonsOffset * _buttonsCount))
{
    image_alpha = _alpha;
    alarm[1] = _alarm;
    event = 1;
    text = ds_list_find_value(global.button_hover, 14);
}

_buttonsCount++;

with (scr_guiCreateInteractive(buttonsContainer, 4711, depth - 1, 0, buttonsOffset * _buttonsCount))
{
    image_alpha = _alpha;
    alarm[1] = _alarm;
    event = 2;
    text = ds_list_find_value(global.button_hover, 51);
}

_buttonsCount++;

with (scr_guiCreateInteractive(buttonsContainer, 4711, depth - 1, 0, buttonsOffset * _buttonsCount))
{
    image_alpha = _alpha;
    alarm[1] = _alarm;
    event = 3;
    text = ds_list_find_value(global.button_hover, 15);
}

_buttonsCount++;
