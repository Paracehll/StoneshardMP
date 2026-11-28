var _flagNameNext = scr_caravanAppearanceGet("flag");
var _flagName = string_replace_all(sprite_get_name(sprite_index), "s_flag_caravan_", "");

if (_flagNameNext != _flagName)
{
    var _flagSpriteIndex = sprite_get_index("s_flag_caravan_" + _flagNameNext, 13512);
    var _flagStage = -1;
    
    switch (_flagSpriteIndex)
    {
        case 13512:
            _flagStage = 0;
            break;
        
        case 3016:
            _flagStage = 1;
            break;
        
        case 6642:
            _flagStage = 2;
            break;
        
        case 9320:
            _flagStage = 3;
            break;
        
        case 13498:
            _flagStage = 4;
            break;
        
        case 5:
            _flagStage = 5;
            break;
        
        case 16500:
            _flagStage = 6;
            break;
        
        case 1128:
            _flagStage = 7;
            break;
        
        case 13473:
            _flagStage = 8;
            break;
    }
    
    with (o_flagmagistrate_shadow02)
    {
        image_index = 0;
        sprite_index = s_brynn_01_flagmagistrate02_shadow_switch;
    }
    
    sprite_index = __asset_get_index(sprite_get_name(_flagSpriteIndex) + "_start");
    image_index = 0;
    flag_sprite = _flagSpriteIndex;
    raise_flag_sprite = sprite_index;
    
    with (o_b_caravan_flag)
    {
        stage = _flagStage;
        event_user(5);
    }
}
