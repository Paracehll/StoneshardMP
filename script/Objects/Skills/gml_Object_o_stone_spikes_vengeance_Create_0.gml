white_col = shader_get_uniform(sh_whiteblend, "u_alpha");
event_inherited();
alarm[0] = 1;
scr_material_stone();
HP = 30;
max_hp = 30;
owner = -4;
inside_particles = 3781;
particles = array_create(0);
corpse_type = 3781;
boulder = -4;
duration = 12;
event_user(10);

with (instance_create_depth(x, y, 0, o_stonespikescracks))
{
    image_index = 8;
    owner = other.id;
}

name = ds_list_find_value(global.inv_text, 65);
