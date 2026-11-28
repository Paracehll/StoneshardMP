function scr_biome_enemy_create_recoursed(arg0, arg1, arg2, arg3, arg4 = 1)
{
    if (position_meeting(arg0, arg1, o_water_grid))
        return 0;
    
    var _argMob = arg3;
    
    if (arg3 == 3967)
        _argMob = choose(3967, 3969);
    else if (arg3 == 3965)
        _argMob = choose(3965, 3966);
    
    if (arg3 == 3892)
    {
        _argMob = scr_FindMobByTag(choose([choose("Fighter", "Assassin"), choose("Fighter", "Tank"), choose("Ranger", "Mage", "Fighter")], ["Fighter", choose("Fighter", "Tank", "Expendable"), choose("Fighter", "Assassin", "Ranger")]), "Brigand", arg4);
        
        repeat (30)
        {
            if (array_length(_argMob) == 0)
                break;
            
            var _xTarget = arg0 + (irandom_range(-2, 2) * 26);
            var _yTarget = arg1 + (irandom_range(-2, 2) * 26);
            var _enemy = scr_enemy_create(_xTarget, _yTarget, __asset_get_index(_argMob[0]), true);
            
            if (_enemy)
            {
                array_delete(_argMob, 0, 1);
                arg2--;
            }
            
            if (!arg2)
                break;
        }
    }
    else
    {
        var _border = 156;
        
        if ((arg0 < _border || arg0 > (room_width - _border)) || (arg1 < _border || arg1 > (room_height - _border)))
            return 0;
        
        if (!scr_pat_prototype(arg0, arg1, 0, 0) && !ds_grid_get_ext(o_controller.posgrid, arg0 div 26, arg1 div 26))
        {
            var _mob = scr_enemy_create(arg0, arg1, _argMob, false);
            
            if (_mob)
                arg2--;
        }
        else if (scr_chance_value(2))
        {
            arg2--;
        }
        
        if (arg2)
            scr_biome_enemy_create_recoursed(arg0 + (irandom_range(-2, 2) * 26), arg1 + (irandom_range(-2, 2) * 26), arg2, arg3);
    }
}
