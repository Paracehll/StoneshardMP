white_col = shader_get_uniform(sh_whiteblend, "u_alpha");
event_inherited();
alarm[0] = 1;
depth = -y + 10;
scr_material_stone_geo();
owner = -4;
inside_particles = 3781;
particles = array_create(0);
corpse_type = 3781;
boulder = -4;
duration = 8;
event_user(10);

with (instance_create_depth(x, y, 0, o_stonespikescracks))
{
    image_index = 8;
    owner = other.id;
}

name = ds_list_find_value(global.inv_text, 49);
customDestroyInherited = customDestroy;

customDestroy = function()
{
    if (room == r_ManticoreCave)
    {
        var _x = x div 26;
        var _y = y div 26;
        var _door_x = -1;
        var _door_y = -1;
        
        with (o_manticorecavedoor)
        {
            _door_x = x div 26;
            _door_y = y div 26;
        }
        
        if (_door_x == _x && _door_y == _y)
            exit;
    }
    
    customDestroyInherited();
};
