function scr_delete_from_enemy_list(arg0, arg1 = combat_array)
{
    var _size = array_length(arg1);
    
    for (var i = 0; i < _size; i++)
    {
        if (arg1[i] == arg0)
        {
            array_delete(arg1, i, 1);
            break;
        }
    }
}
