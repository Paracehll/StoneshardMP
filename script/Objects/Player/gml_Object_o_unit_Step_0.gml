if (alarm_check(alarm_visible))
{
    if (!is_visible_in_fog)
        visible = is_visible();
}

if (alarm_check(alarm_fake_destroy))
{
    if (isFakeMob)
    {
        scr_fakeEnemyDestroy(fake_destroy_damage_received, fake_destroy_psy_effect);
        exit;
    }
}

var _speed = spd;

if (!is_moving && point_distance(x, y, xx, yy) > _speed)
{
    if (x != xx)
        image_xscale = sign(x - xx);
    
    var _x = x div 26;
    var _y = y div 26;
    
    with (o_controller)
    {
        if (!other.is_poly_cell)
            scr_collision_clear(newgrid, _x, _y);
        
        ds_grid_set(posgrid, _x, _y, -4);
    }
    
    diff_x = x - xx;
    diff_y = y - yy;
    x = xx;
    y = yy;
    is_moving = true;
    
    if (oldisGround == true && isGround == false)
        instance_create_depth(x, y, depth, o_waterpart_emitter);
    
    oldisGround = isGround;
    event_user(5);
}
else
{
    if (global.Upspeed)
    {
        diff_x = 0;
        diff_y = 0;
        draw_x = x;
        draw_y = y;
    }
    
    var _abs_diff_x = abs(diff_x);
    var _abs_diff_y = abs(diff_y);
    
    if ((_abs_diff_x + _abs_diff_y) > 0)
    {
        var _shift = 0.4;
        var _dSpeed = 2;
        
        if (instance_is(id, 5376) && _abs_diff_x > 0 && _abs_diff_y > 0)
            _dSpeed = 0.5;
        
        if (isGround == 0)
            _shift = 0;
        
        if (_abs_diff_x > (_speed / 2))
            diff_x = scr_approach((_abs_diff_x - (_speed / 3)) * sign(diff_x), 0, _dSpeed);
        else
            diff_x = 0;
        
        if (_abs_diff_y > (_speed / 2))
            diff_y = scr_approach((_abs_diff_y - (_speed / 3)) * sign(diff_y), 0, _dSpeed);
        else
            diff_y = 0;
        
        _shift = 0.7;
        var _drawX = lerp(draw_x, x + diff_x, _shift);
        var _drawY = lerp(draw_y, y + diff_y, _shift);
        draw_x += min(_drawX - draw_x, _speed);
        draw_y += min(_drawY - draw_y, _speed);
        
        if (visible && is_moving && isGround != 1 && scr_chance_value(50))
            instance_create_depth(draw_x, draw_y, depth, o_waterround);
        
        if (instance_exists(o_snowGenerationController))
            instance_create_depth(draw_x, draw_y, 0, o_trail);
        
        intway += (_speed / 2);
        
        if (global.spriteangle)
            image_angle = 6 * sin(intway / 20);
        else
            image_angle = 0;
    }
    else
    {
        var _angleDiss = (diss / 10) * sin(diss / 50);
        image_angle = lerp(image_angle, _angleDiss, 0.2);
        
        if (is_moving)
        {
            if (is_player_ancestor)
                event_user(7);
            
            is_moving = false;
        }
        
        if (!movingIsDone)
        {
            scr_unitTurnPositionEvents();
            isGround = scr_is_ground_unit(x, y);
            
            if (isGround == 0)
                oneStepAnimation = true;
            
            movingIsDone = true;
        }
        
        draw_x = x + diff_x;
        draw_y = y + diff_y;
    }
}

hasFootwave = visible && !is_flying && isGround == 1 && instance_exists(o_controller) && ds_grid_get_ext(o_controller.seaGrid, x div 26, y div 26) != 999 && position_meeting(x, y, c_shoreportwaves);
