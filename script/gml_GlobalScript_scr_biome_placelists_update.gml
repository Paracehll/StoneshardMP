function scr_biome_placelists_update()
{
    placelist = scr_biome_free_places_list_fill(placelist);
    placelistSize = ds_list_size(placelist) div 2;
    decallist = scr_biome_free_places_list_fill(decallist, -2);
    decallistSize = ds_list_size(decallist) div 2;
}
