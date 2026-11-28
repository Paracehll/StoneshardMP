function scr_caravanEventRemoveSceneFromEventList(arg0)
{
    var _scene_index = ds_list_find_index(global.caravan_scenes, arg0);
    
    if (_scene_index != -1)
    {
        if (ds_list_find_index(global.caravan_scenes_triggered, arg0) == -1)
            ds_list_add(global.caravan_scenes_triggered, arg0);
        
        ds_list_delete(global.caravan_scenes, _scene_index);
    }
}
