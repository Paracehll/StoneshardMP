function scr_adaptiveMenusInit()
{
    var _offsetArray = scr_adaptiveMenusGetOffset();
    var _titleOffsetArray = scr_adaptiveMenusTitleGetOffset();
    adaptiveOffsetX = _offsetArray[0];
    adaptiveOffsetY = _offsetArray[1];
    adaptiveTitleOffsetX = _titleOffsetArray[0];
    adaptiveTitleOffsetY = _titleOffsetArray[1];
    sprite_index = scr_adaptiveMenusGetSprite();
    image_index = 0;
    image_speed = 0;
}
