if (instance_exists(c_skill_aura_smoke))
{
    with (c_skill_aura_smoke)
    {
        if (duration > 0 && activation_duration <= 0)
        {
            var _x = x div 26;
            var _y = y div 26;
            
            with (o_controller)
            {
                if ((ds_grid_get_ext(wallgrid, _x, _y, 0) & 1) == 0)
                    wallgrid_add(_x, _y, 1);
            }
        }
    }
}
else
{
    instance_destroy();
}
