event_inherited()
with (owner)
{
    var _Block_PowerMax = Block_PowerMax
    var _Block_Power = Block_Power
    var _Precent_Block_Power = math_round(((_Block_Power / _Block_PowerMax) * 100))
    if (_Precent_Block_Power < 0)
        _Precent_Block_Power = 0
    var _turns = math_round(((Block_Recovery * _Block_PowerMax) / 100))
    var _PRR = (string(PRR) + "%")
    other.titlePartLeft = ("Block Power" + scr_actionsLogGetSpace())
    other.titlePartRight = (string(_Precent_Block_Power) + "%")
    other.titleColor = (_Precent_Block_Power >= 50 ? 16777215 : make_colour_rgb(158, 27, 49))
    other.description = "The amount of ~r~Damage~/~ you can block with a successful ~lg~Block Chance~/~ (~w~$~/~).\n ~w~$~/~ ~w~Block Power~/~ will be restored at the start of the next turn."
    other.description = scr_colorTextStringPlaceholdersReplace(other.description, [_PRR, _turns])
}
titleHeight = scr_stringGetHeight((titlePartLeft + titlePartRight), global.f_digits, textScale)
scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(157, 154, 154), minWidth, textScale)
descriptionHeight = ds_map_find_value(descriptionTextMap, "height")
contentWidth = minWidth
contentHeight = ((titleHeight + lineHeight) + descriptionHeight)
