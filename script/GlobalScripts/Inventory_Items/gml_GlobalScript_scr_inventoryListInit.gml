function scr_inventoryListInit()
{
    if (global.is_load_game)
    {
        global.inventoryDataList = ds_map_find_value(global.saveDataMap, "inventoryDataList");
        
        if (!(0 || global.playerGridX == -4))
        {
            global.caravanStashDataList1 = ds_map_find_value(global.saveDataMap, "caravanStashDataList1");
            global.caravanStashDataList2 = ds_map_find_value(global.saveDataMap, "caravanStashDataList2");
            global.caravanStashDataList3 = ds_map_find_value(global.saveDataMap, "caravanStashDataList3");
            global.caravanStashDataList4 = ds_map_find_value(global.saveDataMap, "caravanStashDataList4");
        }
    }
    else
    {
        global.inventoryDataList = __dsDebuggerListCreate();
        ds_map_add_list(global.saveDataMap, "inventoryDataList", global.inventoryDataList);
        
        if (!(0 || global.playerGridX == -4))
        {
            global.caravanStashDataList1 = __dsDebuggerListCreate();
            global.caravanStashDataList2 = __dsDebuggerListCreate();
            global.caravanStashDataList3 = __dsDebuggerListCreate();
            global.caravanStashDataList4 = __dsDebuggerListCreate();
            ds_map_add_list(global.saveDataMap, "caravanStashDataList1", global.caravanStashDataList1);
            ds_map_add_list(global.saveDataMap, "caravanStashDataList2", global.caravanStashDataList2);
            ds_map_add_list(global.saveDataMap, "caravanStashDataList3", global.caravanStashDataList3);
            ds_map_add_list(global.saveDataMap, "caravanStashDataList4", global.caravanStashDataList4);
        }
    }
}
