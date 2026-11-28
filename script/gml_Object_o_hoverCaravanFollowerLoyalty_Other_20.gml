event_inherited();
var _linesHeight = 0;

with (owner)
    other.loyalty = loyalty;

var _tierKey = scr_caravanFollowerLoyaltyTierGet(loyalty);
title = "~w~" + ds_map_find_value_ext(global.caravan_follower_loyalty_text, "standing", "N/A") + "~/~" + scr_actionsLogGetSpace() + ds_map_find_value_ext(global.caravan_follower_loyalty_text, _tierKey, "N/A");
scr_colorTextCreate(titleTextMap, title, scr_caravanFollowerLoyaltyTierGetColor(_tierKey), minWidth, textScale);
titleHeight = ds_map_find_value(titleTextMap, "height");
_linesHeight += lineHeight;
info = ds_map_find_value_ext(global.caravan_follower_loyalty_text, "info", "N/A");
scr_colorTextCreate(infoTextMap, info, 16777215, minWidth, textScale);
infoHeight = ds_map_find_value(infoTextMap, "height");
_linesHeight += lineHeight;
description = ds_map_find_value_ext(global.caravan_follower_loyalty_text, "desc", "N/A");
scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(157, 154, 154), minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");
contentWidth = minWidth;
contentHeight = titleHeight + infoHeight + descriptionHeight + _linesHeight;
