event_inherited();
branchTitle = scr_stringTransform(ds_map_find_value_ext(global.caravan_upgrade_category, branchKey, branchKey), true);
branchSprite = __asset_get_index("s_caravanBranch_" + branchKey);
contentWidth = sprite_get_width(branchSprite) * surfaceScale;
contentHeight = sprite_get_height(branchSprite) * surfaceScale;
