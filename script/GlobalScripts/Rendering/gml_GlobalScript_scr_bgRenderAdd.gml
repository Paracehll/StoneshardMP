function scr_bgRenderAdd(arg0 = 0, arg1 = true)
{
    var _bgRender = instance_find(o_background_render, arg0);
    
    if (_bgRender != -4)
    {
        var _spriteDataArray = [object_index, sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, color_premultalpha(image_blend, image_alpha), image_alpha];
        
        with (_bgRender)
            ds_list_add(decalsPendingList, _spriteDataArray);
    }
    
    if (arg1)
        instance_destroy();
}
