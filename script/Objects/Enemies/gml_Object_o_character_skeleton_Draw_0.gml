draw_self();
var _skeletonX = x;
var _skeletonY = y;

for (var _i = 0; _i < guiChildrenCount; _i++)
{
    with (scr_guiContainerChildrenFindNearest(ds_list_find_value(guiChildrenList, _i), 5887))
    {
        var _alpha = 1 - (currentValue / 100);
        
        if (_alpha > 0)
            draw_sprite_ext(spriteBodyPart, 0, _skeletonX, _skeletonY, image_xscale, image_yscale, image_angle, image_blend, _alpha);
    }
}
