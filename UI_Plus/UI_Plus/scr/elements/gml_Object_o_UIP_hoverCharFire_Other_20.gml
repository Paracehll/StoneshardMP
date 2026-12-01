event_inherited()
with (owner)
{
    var _Backfire_damage = Backfire_Damage
    other.titlePartLeft = ("Backfire Damage" + scr_actionsLogGetSpace())
    other.titlePartRight = (string(_Backfire_damage) + "%")
    other.titleColor = (_Backfire_damage <= 50 ? 16777215 : make_colour_rgb(158, 27, 49))
    other.description = "The amount of ~r~Damage~/~ you will take from a backfire is ~r~$~/~~r~%~/~ of the cost of the spell.\n Your backfire chance is ~r~$~/~~r~%~/~."
    other.description = scr_colorTextStringPlaceholdersReplace(other.description, [_Backfire_damage, Miscast_Chance])
}
titleHeight = scr_stringGetHeight((titlePartLeft + titlePartRight), global.f_digits, textScale)
scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(157, 154, 154), minWidth, textScale)
descriptionHeight = ds_map_find_value(descriptionTextMap, "height")
contentWidth = minWidth
contentHeight = ((titleHeight + lineHeight) + descriptionHeight)
