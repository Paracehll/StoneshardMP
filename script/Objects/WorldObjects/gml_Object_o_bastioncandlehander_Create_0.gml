event_inherited();
depth = -y + 18;
scr_material_metal();
particles = array_create(0);
scr_particle_init(51, random_range(3, 6), 3781);
size = "small";
hp = 25;
max_hp = hp;
name = ds_list_find_value(global.inv_text, 52);
candlesArray = false;
candlesArrayLength = 0;

customDestroy = function()
{
    scr_mp_clear_tiles(id);
    
    for (var _i = 0; _i < candlesArrayLength; _i++)
        instance_destroy(candlesArray[_i]);
};

alarm[1] = 5;
scr_light_grid_set(grid_x, grid_y, 2);
