function scr_trade_category_choose_sprite()
{
    var _sprite = -1;
    
    switch (category)
    {
        case "food":
            _sprite = 6878;
            click_snd = 1296;
            number = 6;
            break;
        
        case "medicine":
            _sprite = 6872;
            number = 5;
            click_snd = 1300;
            break;
        
        case "scroll":
            _sprite = 6884;
            click_snd = 1295;
            number = 9;
            break;
        
        case "material":
            _sprite = 6882;
            click_snd = 1299;
            number = 10;
            break;
        
        case "all":
            _sprite = 6880;
            number = 1;
            break;
        
        case "armor":
            _sprite = 6879;
            click_snd = 1294;
            number = 3;
            break;
        
        case "weapon":
            _sprite = 6886;
            click_snd = 1305;
            number = 2;
            break;
        
        case "potion":
            _sprite = 6876;
            click_snd = 1302;
            number = 8;
            break;
        
        case "jewelry":
            _sprite = 6874;
            click_snd = 1298;
            number = 4;
            break;
        
        case "tool":
            _sprite = 6885;
            click_snd = 1297;
            number = 7;
            break;
        
        case "valuable":
        case "commodity":
        case "treasure":
        case "hide":
            _sprite = 6875;
            click_snd = 1303;
            number = 11;
            break;
        
        case "other":
            _sprite = 6870;
            click_snd = 1301;
            number = 12;
            break;
    }
    
    if (global.resolution == "1280x720" || global.resolution == "1280x800")
        _sprite = __asset_get_index(sprite_get_name(_sprite) + "_small");
    
    scr_buttonSpriteDataUpdate(_sprite);
    scr_guiSizeUpdate(id, sprite_width, sprite_height);
    name = ds_list_find_value(global.trade_category, number);
}
