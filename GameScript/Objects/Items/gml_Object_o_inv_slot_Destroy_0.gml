scr_item_cells_update(id, false);
event_inherited();
slotDestroyed = true;
scr_item_select(false);
hoverID = scr_hoverDestroy(hoverID, false);
hoverComparisonID = scr_hoverDestroy(hoverComparisonID, false);
hoverComparisonIndex = -1;

if (ds_exists(data, ds_type_map))
{
    if (ds_map_find_value(data, "is_quest_item"))
    {
        if (total_destroy)
            scr_steam_achivment("Handle_With_Care");
    }
}

if (instance_exists(owner))
{
    if (loot_object || !object_is_ancestor(owner.object_index, o_container_inventory))
    {
        if (!(0 || global.playerGridX == -4))
        {
            if (scr_caravanEventExists())
                scr_caravanEventCheckItemDropTriggerConditions(id);
        }
        
        scr_notify("Delete");
    }
}
