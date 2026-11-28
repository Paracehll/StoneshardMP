visible = false;

with (o_waterMask)
{
    if (scr_isInBounds(x, y, sprite_width, sprite_height, global.cameraX, global.cameraY, global.cameraX + global.cameraWidth, global.cameraY + global.cameraHeight))
    {
        other.visible = true;
        break;
    }
}

for (var _i = 0; _i < rendersArrayLength; _i++)
    rendersArray[_i].visible = visible;
