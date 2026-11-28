function scr_fogrender_init()
{
    mask_cache = global.__fogMaskCache;
    ray_cache = global.__fogRayCache;
    queue = ds_queue_create();
    floodfill_x = 0;
    floodfill_y = 0;
    fog_list_index = 0;
    scr_fogrender_alternative_init();
    
    fog_mask_get = function(arg0)
    {
        return scr_circle_mask_get(arg0, mask_cache);
    };
}

global.__fogMaskCache = {};
global.__fogRayCache = {};
