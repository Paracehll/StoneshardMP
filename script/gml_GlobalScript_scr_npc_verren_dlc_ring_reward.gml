function scr_npc_verren_dlc_ring_reward()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        image_index = 1;
        scr_inventory_add_weapon("Verren Ring", UnknownEnum.Value_6);
        ds_map_replace(global.characterDataMap, "verren_ring", true);
    }
    
    return 0;
}

enum UnknownEnum
{
    Value_6 = 6
}
