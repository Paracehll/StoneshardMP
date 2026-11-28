function scr_bs_track_init()
{
    if (!variable_global_exists("enemy_balance_csv") || !is_array(global.enemy_balance_csv))
        return false;
    
    var tbl = global.enemy_balance_csv;
    var rowCount = array_length(tbl);
    
    if (rowCount < 2 || !is_array(tbl[0]))
        return false;
    
    if (!variable_global_exists("enemy_name") || !scr_bs_is_map(global.enemy_name))
        return false;
    
    if (scr_bs_is_map(bs_cols))
        ds_map_destroy(bs_cols);
    
    if (scr_bs_is_map(bs_track))
        ds_map_destroy(bs_track);
    
    if (scr_bs_is_map(bs_rowof))
        ds_map_destroy(bs_rowof);
    
    if (scr_bs_is_map(bs_objkey))
        ds_map_destroy(bs_objkey);
    
    bs_cols = ds_map_create();
    bs_track = ds_map_create();
    bs_rowof = ds_map_create();
    bs_objkey = ds_map_create();
    var head = tbl[0];
    var headCount = array_length(head);
    
    for (var c = 0; c < headCount; c++)
    {
        var colName = string_trim(string(head[c]));
        
        if (colName != "" && !ds_map_exists(bs_cols, colName))
            ds_map_add(bs_cols, colName, c);
    }
    
    var colId = ds_map_find_value(bs_cols, "ID");
    var colFaction = ds_map_find_value(bs_cols, "faction");
    
    if (is_undefined(colId) || is_undefined(colFaction))
        return false;
    
    for (var r = 1; r < rowCount; r++)
    {
        var key = scr_bs_cell(r, 0);
        
        if (key == "" || string_char_at(key, 1) == "[" || string_copy(key, 1, 2) == "//")
            continue;
        
        if (!ds_map_exists(bs_rowof, key))
            ds_map_add(bs_rowof, key, r);
        
        var objName = scr_bs_cell(r, colId);
        
        if (string_copy(objName, 1, 2) != "o_")
            continue;
        
        if (scr_bs_family(scr_bs_cell(r, colFaction)) == 0)
            continue;
        
        if (scr_bs_name(key) == "")
            continue;
        
        ds_map_set(bs_track, key, 1);
        
        if (!ds_map_exists(bs_objkey, objName))
            ds_map_add(bs_objkey, objName, key);
    }
    
    return true;
}
