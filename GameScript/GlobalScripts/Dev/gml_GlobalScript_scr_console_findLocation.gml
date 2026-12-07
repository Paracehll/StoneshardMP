function scr_console_findlocation(arg0)
{
    var size = ds_map_size(global.locationMap);
    var key = ds_map_find_first(global.locationMap);
    var statMap = array_create(0);
    var inputParam = arg0[0];
    
    for (var i = 0; i < size; i++)
    {
        var location = ds_map_find_value(global.locationMap, key);
        var param = [location.name, location.class, location.subtype];
        
        for (var k = 0; k < 3; k++)
        {
            if (string_lower(param[k]) == string_lower(inputParam))
                array_push(statMap, string(location.x) + ":" + string(location.y) + "-" + string(location.name));
        }
        
        key = ds_map_find_next(global.locationMap, key);
    }
    
    size = array_length(statMap);
    scr_console_output_list(inputParam + ": ", white);
    
    for (var i = 0; i < size; i++)
        scr_console_output_list(statMap[i], gray);
}

function scr_console_findlocation_help()
{
    return [["findlocation [name | class | subtype]", green], ["Ищет на глобальной карте локации заданого сабтипа и возвращает их координаты", gray], ["Возможные сабтипы; Camp, Animal, HumanSettlement, Dens, Places, Bastion, Infrastructure, Road, Crypt, Catacombs", white]];
}
