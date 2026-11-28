function scr_biome_connet_generation()
{
    for (var i = 0; i < ds_list_size(dominate_biomes_list); i++)
    {
        var nighb = ds_list_find_value(dominate_biomes_list, i);
        
        if (neighbourtile == nighb)
        {
            var controller = ds_map_find_value(global.biomeControllerMap, neighbourtile);
            event_perform_object(controller, ev_other, ev_user13);
            exit;
        }
    }
}
