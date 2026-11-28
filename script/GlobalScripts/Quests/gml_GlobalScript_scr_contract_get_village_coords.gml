function scr_contract_get_village_coords(arg0)
{
    var _location = scr_glmap_getLocation(arg0);
    var _coordinate = string(_location.x) + "/" + string(_location.y);
    
    switch (arg0)
    {
        case "Osbrook":
            _location = scr_glmap_getLocation("RoadsideTower");
            _coordinate += ("/" + string(_location.x) + "/" + string(_location.y));
            
            if (scr_npc_check_time_period(3))
            {
                _location = scr_glmap_getLocation("TheDrunkenWoodsmanTavern");
                _coordinate += ("/" + string(_location.x) + "/" + string(_location.y));
            }
            else if (scr_npc_check_time_period(1))
            {
                _location = scr_glmap_getLocation("Mill");
                _coordinate += ("/" + string(_location.x) + "/" + string(_location.y));
            }
            
            break;
        
        case "Mannshire":
            _location = scr_glmap_getLocation("SouthernOutpost");
            _coordinate += ("/" + string(_location.x) + "/" + string(_location.y));
            
            if (scr_npc_check_time_period(3))
            {
                _location = scr_glmap_getLocation("Winery");
                _coordinate += ("/" + string(_location.x) + "/" + string(_location.y));
            }
            else if (scr_npc_check_time_period(1))
            {
                _location = scr_glmap_getLocation("NewOrchard");
                _coordinate += ("/" + string(_location.x) + "/" + string(_location.y));
            }
            
            break;
        
        case "Denbrie":
            _location = scr_glmap_getLocation("KendricksHomestead");
            _coordinate += ("/" + string(_location.x) + "/" + string(_location.y));
            _location = scr_glmap_getLocation("BridgeCamp");
            _coordinate += ("/" + string(_location.x) + "/" + string(_location.y));
            break;
        
        case "RottenWillow":
            _location = scr_glmap_getLocation("CoalBurners");
            _coordinate += ("/" + string(_location.x) + "/" + string(_location.y));
            _location = scr_glmap_getLocation("OakenGrove");
            _coordinate += ("/" + string(_location.x) + "/" + string(_location.y));
            break;
    }
    
    return _coordinate;
}
