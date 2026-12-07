function scr_psy_diet_recalc()
{
    if (!(room != r_p_tutorial && global.__psy_is_active))
        exit;
    
    with (o_player)
    {
        var _dietList = ds_map_find_value(psyData, "DietMoraleList");
        var _count = ds_list_size(_dietList);
        var _food_checked = array_create(0);
        var _penalty_map = ds_map_find_value(psyData, "MoraleDietPenaltyMap");
        var _food = "";
        var _repeat = 0;
        
        for (var i = 0; i < _count; i++)
        {
            _food = ds_map_find_value(ds_list_find_value(_dietList, i), "type");
            
            if (array_indexof(_food_checked, _food) == -1)
            {
                _repeat = 0;
                array_push(_food_checked, _food);
                var j = i + 1;
                
                while (j < _count)
                {
                    if (ds_map_find_value(ds_list_find_value(_dietList, j), "type") == _food)
                        _repeat++;
                    
                    j++;
                }
                
                var _value = -0.5 * (_repeat - 10);
                ds_map_set(_penalty_map, _food, min(0, _value));
            }
        }
    }
    
    with (o_inv_food_parent)
        scr_consum_morale_diet_update();
}
