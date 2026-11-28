function scr_bs_cell(arg0, arg1)
{
    if (!variable_global_exists("enemy_balance_csv") || !is_array(global.enemy_balance_csv))
        return "";
    
    var tbl = global.enemy_balance_csv;
    var r = arg0;
    var c = arg1;
    
    if (!is_real(r) || r < 0 || r >= array_length(tbl))
        return "";
    
    var row = tbl[r];
    
    if (!is_array(row) || !is_real(c) || c < 0 || c >= array_length(row))
        return "";
    
    var val = row[c];
    
    if (is_undefined(val))
        return "";
    
    return string_trim(string(val));
}
