var _text = ds_list_find_value(o_characterBottomContainer.textsList, number);
var _value = ds_list_find_value(o_characterBottomContainer.valuesList, number);

if (hoverID != -4)
    draw_self();

scr_drawText(x + 2, y + (image_yscale / 2), _text, textColor, 0, 1);

if (_value != "TEXT")
{
    var _valueColor = ds_list_find_value(o_characterBottomContainer.colorsList, number);
    scr_drawText((x + image_xscale) - 2, y + (image_yscale / 2), _value, _valueColor, 2, 1);
}
