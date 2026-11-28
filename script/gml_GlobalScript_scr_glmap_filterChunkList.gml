function scr_glmap_filterChunkList(arg0, arg1)
{
    if (arg1 == -4)
        arg1 = scr_glmap_createFilter(-4);
    
    var biomeFilter = arg1[UnknownEnum.Value_0];
    var minWilderness = arg1[UnknownEnum.Value_1];
    var encountSavezone = arg1[UnknownEnum.Value_2];
    var roadSavezone = arg1[UnknownEnum.Value_3];
    var waterSavezone = arg1[UnknownEnum.Value_4];
    var collisionSavezone = arg1[UnknownEnum.Value_5];
    var biomeSaveZone = arg1[UnknownEnum.Value_6];
    var riverFilter = false;
    var resultArray = [];
    
    if (waterSavezone == -14 || waterSavezone == -13 || waterSavezone == -11 || waterSavezone == -12)
        riverFilter = true;
    
    var filtersLength = array_length(biomeFilter);
    
    if (!riverFilter)
    {
        for (var a = 0; a < array_length(arg0); a++)
        {
            var zoneSelect = arg0[a];
            
            if (biomeFilter != -3)
            {
                for (var i = 0; i < filtersLength; i++)
                {
                    var filteredBiome = biomeFilter[i];
                    var currentBiom = filteredBiome[UnknownEnum.Value_0];
                    var minForestWeight = filteredBiome[UnknownEnum.Value_1];
                    
                    if (minForestWeight == -3)
                        minForestWeight = 0;
                    
                    if (scr_array_get_index(zoneSelect.biomes, currentBiom))
                    {
                        if (zoneSelect.forest >= minForestWeight || minForestWeight == -3)
                        {
                            if (zoneSelect.river >= riverFilter)
                            {
                                array_set(resultArray, array_length(resultArray), zoneSelect);
                                break;
                            }
                        }
                    }
                }
            }
            else if (zoneSelect.river >= riverFilter)
            {
                array_set(resultArray, array_length(resultArray), zoneSelect);
            }
        }
    }
    else
    {
        array_copy(resultArray, 0, arg0, 0, array_length(arg0));
    }
    
    var beforeArray = arg0;
    return resultArray;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6
}
