event_inherited();
layersNamesPrefix = "RandomTrader_";

switch (scr_globaltile_get("RandomTraderIndex", global.locationX, global.locationY, -1))
{
    case 0:
        ds_list_add(layersNamesInitList, layersNamesPrefix + "Jibean");
        break;
    
    case 1:
        ds_list_add(layersNamesInitList, layersNamesPrefix + "Fjall");
        break;
    
    case 2:
        ds_list_add(layersNamesInitList, layersNamesPrefix + "Skadian");
        break;
    
    case 3:
        ds_list_add(layersNamesInitList, layersNamesPrefix + "Nistrian");
        break;
}
