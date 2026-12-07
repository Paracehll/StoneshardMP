event_inherited();
event_user(10);
particles = array_create(0);
scr_particle_init(70, random_range(8, 15), 8584);
scr_particle_init(44, random_range(3, 6), 8584);
scr_material_wood();
name = ds_list_find_value(global.inv_text, 50);
is_poly_cell_fix = false;
poly_cell_instance = -4;

customDestroy = function()
{
    scr_mp_clear_tiles(id);
    
    if (is_poly_cell_fix)
    {
        if (instance_exists(poly_cell_instance))
        {
            with (poly_cell_instance)
                scr_enemy_poly_cell_fill();
        }
    }
    
    __show_debug_message("customDestroy breakingStuffMultiTile");
};
