function scr_inventory_get_cell_param(arg0 = object_index)
{
    var _cellsDataArray = -1;
    
    if (arg0 == asset_get_index("o_inv_bounty_moneybag"))
    {
        var _bp_cell_type = asset_get_index("o_inv_gold_parent");
        
        if (variable_instance_exists(id, "data") && ds_exists(data, ds_type_map) && ds_map_find_value_ext(data, "bp_level", 1) >= 4)
            _bp_cell_type = asset_get_index("o_inv_slot");
        
        return [[5, 4, _bp_cell_type]];
    }
    
    if (arg0 == asset_get_index("o_inv_bounty_basket"))
    {
        var _bp_basket_type = asset_get_index("o_inv_slot");
        return [[3, 3, _bp_basket_type], [3, 3, _bp_basket_type], [3, 3, _bp_basket_type], [3, 3, _bp_basket_type]];
    }
    
    switch (arg0)
    {
        case 4499:
            _cellsDataArray = [[100, 100, 4770]];
            break;
        
        case 4774:
        case 4260:
            _cellsDataArray = [[5, 4, 4770]];
            break;
        
        case 414:
        case 3282:
        case 2646:
        case 3598:
        case 2967:
        case 1861:
            _cellsDataArray = [[7, 5, 4776], [7, 1, 3666]];
            break;
        
        case 5035:
        case 4107:
            _cellsDataArray = [[2, 3, 5276]];
            break;
        
        case 5038:
        case 4111:
            _cellsDataArray = [[4, 3, 5276]];
            break;
        
        case 5036:
        case 4108:
        case 5037:
        case 4109:
            _cellsDataArray = [[3, 3, 5276]];
            break;
        
        case 5043:
        case 4116:
        case 5041:
        case 4114:
            _cellsDataArray = [[3, 2, 5281]];
            break;
        
        case 5040:
        case 4113:
            _cellsDataArray = [[2, 2, 5281]];
            break;
        
        case 5042:
        case 4115:
            _cellsDataArray = [[4, 2, 5281]];
            break;
        
        case 5045:
        case 4261:
            _cellsDataArray = [[7, 5, 4769]];
            break;
        
        case 3462:
        case 8564:
            _cellsDataArray = [[6, 2, 5177], [6, 2, 1021], [6, 2, 4769]];
            break;
        
        case 2837:
        case 2361:
            _cellsDataArray = [[4, 3, 4769], [4, 3, 4769]];
            break;
        
        case 5072:
        case 4350:
            _cellsDataArray = [[1, 1, 4769], [1, 1, 4769], [1, 1, 4769], [1, 1, 4769], [1, 1, 4769], [1, 1, 4769], [1, 1, 4769], [1, 1, 4769], [1, 1, 4769], [1, 1, 4769], [1, 1, 4769], [1, 1, 4769]];
            break;
        
        case 2697:
        case 5730:
            _cellsDataArray = [[5, 3, 3666]];
            break;
        
        case 911:
        case 80:
            _cellsDataArray = [[5, 3, 5179], [2, 2, 4769], [2, 2, 4769]];
            break;
        
        case 2904:
        case 9494:
            _cellsDataArray = [[3, 4, 4769]];
            break;
        
        case 300:
        case 2873:
            _cellsDataArray = [[3, 3, 4769], [3, 3, 4769], [3, 3, 4769], [3, 3, 4769]];
            break;
        
        case 1619:
        case 3787:
            _cellsDataArray = [[1, 3, 4769], [2, 4, 3609], [2, 3, 5226], [6, 2, 4769]];
            break;
        
        case 1153:
        case 2429:
            _cellsDataArray = [[1, 3, 5234], [2, 3, 5236], [1, 3, 5234], [6, 3, 4769]];
            break;
        
        case 2836:
        case 1856:
            _cellsDataArray = [[1, 2, 3192], [1, 2, 3192], [1, 2, 3192], [1, 2, 3192], [1, 2, 3192], [1, 2, 3192]];
            break;
        
        case 1491:
        case 2693:
            _cellsDataArray = [[1, 2, 3192], [1, 2, 3192], [1, 2, 3192], [1, 2, 3192]];
            break;
        
        default:
            _cellsDataArray = [[7, 5, 4769]];
            break;
    }
    
    switch (arg0)
    {
        case 9683:
        case 9684:
        case 9682:
            _cellsDataArray = [[5, 5, 4776], [5, 2, 3353], [5, 5, 4770]];
            break;
    }
    
    switch (arg0)
    {
        case 9685:
        case 9686:
            _cellsDataArray = [[6, 3, 5276]];
            break;
        
        case 9687:
        case 9688:
            _cellsDataArray = [[6, 2, 5281]];
            break;
    }
    
    switch (arg0)
    {
        case 9690:
        case 9691:
        case 9689:
            _cellsDataArray = [[8, 2, 5220]];
            break;
    }
    
    return _cellsDataArray;
}
