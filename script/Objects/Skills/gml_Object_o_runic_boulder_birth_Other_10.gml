if (!is_execute)
{
    if (instance_exists(o_player))
    {
        if (instance_exists(point))
        {
            if (instance_exists(owner))
            {
                var xx, yy;
                
                if (is_player(owner))
                {
                    xx = scr_round_cell(point.x) + 13;
                    yy = scr_round_cell(point.y) + 13;
                }
                else
                {
                    with (owner)
                    {
                        if (is_array(jumpCoordsArray) && array_length(jumpCoordsArray) && instance_exists(target))
                        {
                            xx = jumpCoordsArray[0] + target.x;
                            yy = jumpCoordsArray[1] + target.y;
                        }
                        else
                        {
                            xx = other.point.x;
                            yy = other.point.y;
                        }
                    }
                }
                
                is_execute = true;
                
                with (instance_create_depth(xx, yy - 9, 0, spell))
                {
                    damage = other.damage;
                    direction = point_direction(x, y, other.point.x, other.point.y);
                    scr_audio_play_at(choose(2045, 2046));
                    name = other.name;
                    owner = other.owner;
                    target = other.point;
                    is_crit = other.is_crit;
                }
                
                with (owner)
                    scr_setside(other.point);
            }
        }
    }
}
