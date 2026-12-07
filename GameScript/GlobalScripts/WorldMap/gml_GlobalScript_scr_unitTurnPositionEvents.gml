function scr_unitTurnPositionEvents()
{
    if (!first_turn)
    {
        scr_unitTurnGetDamageFromTileMark(true);
        
        with (o_db_gaping_wound)
        {
            if (instance_exists(target) && target.id == other.id)
                do_bleed();
        }
    }
    
    var _isGround = scr_is_ground_unit(x, y);
    
    if (_isGround == -1)
    {
        scr_restore_mp(id, -Swimming_Cost);
        
        if (is_player_ancestor)
        {
            if (MP <= (max_mp * 0.3))
                scr_random_speech("swimLowMP", -4, id);
        }
        
        if (MP == 0)
        {
            scr_simple_damage(id, 0.15 * max_hp);
            
            if (HP <= 0)
                blood_emit = false;
        }
        
        var _wet = scr_instance_exists_in_list(5933);
        
        if (!_wet)
            scr_effect_create(5933, 360, id, id);
        else
            _wet.duration = 360;
        
        with (scr_instance_exists_in_list(5912))
            instance_destroy();
    }
    else if (_isGround == 0)
    {
        var _wet = scr_instance_exists_in_list(5933);
        
        if (!_wet)
        {
            scr_effect_create(5933, 3, id, id);
        }
        else
        {
            with (_wet)
            {
                if (duration < 90)
                    changeDuration(3);
            }
        }
    }
    
    var _grid_x = grid_x;
    var _grid_y = grid_y;
    var _id = id;
    
    if (!is_flying)
    {
        with (o_campfire_crafted)
        {
            if (grid_x == _grid_x && grid_y == _grid_y)
            {
                if (is_fire)
                {
                    with (instance_create_depth(x, y, depth, o_damage_dealer))
                    {
                        target = _id;
                        name = ds_map_find_value_ext(global.actionsLogAOE, "fire", "fire");
                        Bodypart_Target = choose("rlegs", "legs");
                        scr_damage_transfer(id, "Fire_Damage", 5);
                        event_user(0);
                    }
                }
                
                HP = 0;
            }
        }
    }
    
    if (stats_is_change)
    {
        scr_atr_calc(id);
        stats_is_change = false;
        
        with (o_skill_ico)
            event_user(15);
    }
}
