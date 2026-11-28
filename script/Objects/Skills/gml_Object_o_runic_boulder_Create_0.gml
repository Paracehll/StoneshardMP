event_inherited();
culling = 2;
alarm[2] = 40;
depth -= 15;
image_speed = 1;
scr_material_stone_geo();
scr_damage_init();
scr_light_constructor(x, y, 0, 5290, 65280, 0);
scr_light_off();
HP = 30;
aura = __dsDebuggerListCreate();
inside_particles = 3781;
particles = array_create(0);
corpse_type = 3781;
is_crit = false;
target = -4;
name = "Runic Boulder";
alarm[1] = 10;
duration = 20;
play_death = true;
is_created = false;
child_buff = -4;
in_focus = false;
owner = -4;
scr_set_lt();
scr_set_hl();
__dsDebuggerListClear(impact_sound);
ds_list_add(impact_sound, 1382, 1383, 1384, 1385);

if (instance_exists(o_fogrender))
    wallgrid_add(x div 26, y div 26, 1);

with (o_fogrender)
    event_user(2);

scr_noise_produce(scr_noise_AOE(id), grid_x, grid_y);
fogBehaviourEnabled = true;
