event_inherited();
depth = -90000;
_width = 265;
_height = 400;
_x = 520;
_y = 0;
x = 1920 - _width - 15;
y = 15;
var _id = id;

with (instance_create_depth(x, y, depth - 10, o_ui_label))
{
    _x = 15;
    _y = 15;
    _text = "Forest noise";
    _color = 16777215;
    _target = _id;
}

with (instance_create_depth(x, y, depth - 10, o_ui_minus_first))
{
    _x = 165;
    _y = 28;
    _target = _id;
}

with (instance_create_depth(x, y, depth - 10, o_ui_label_first))
{
    _x = 198;
    _y = 19;
    _text = string(o_globalmap_controller.forestNoiseSize);
    _target = _id;
    _color = 16777215;
    _align = 1;
}

with (instance_create_depth(x, y, depth - 10, o_ui_plus_first))
{
    _x = 230;
    _y = 28;
    _target = _id;
}

with (instance_create_depth(x, y, depth - 10, o_ui_button_generate))
{
    _x = 132;
    _y = 367;
    _target = _id;
    _text = "Generate";
}
