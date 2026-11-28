event_inherited();
var _list = scr_atr(recipes_list_key);

if (ds_list_find_index(_list, idName) < 0)
{
    ds_list_add(_list, idName);
    var _size = ds_list_size(_list);
    
    if (recipes_list_key == "recipesFoodOpened")
    {
        if (_size >= 32)
            scr_steam_achivment("Yes_Chef");
        
        scr_characterStatsUpdateAdd("learnedRecipes", 1);
    }
    else
    {
        if (_size >= 15)
            scr_steam_achivment("DIY_or_Die");
        
        scr_characterStatsUpdateAdd("learnedSchematics", 1);
    }
}

with (object_index)
{
    charge = 0;
    ds_map_replace(data, "charge", charge);
    generate_mid_text();
}

instance_destroy(o_notification);

with (scr_notificationCreate(icon, title, name, room_speed, false))
    scr_guiLayoutOffsetUpdate(id, (global.cameraWidth - sprite_width) / 2, (global.cameraHeight / 2) - 140);

scr_actionsLog(log_text, [scr_actionsLogGetName(5376), scr_actionsLogGetName(id)]);

with (o_craftingMenu)
{
    event_user(11);
    event_user(13);
    event_user(12);
}
