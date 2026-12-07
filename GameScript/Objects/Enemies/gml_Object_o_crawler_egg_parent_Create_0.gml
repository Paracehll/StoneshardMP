white_col = shader_get_uniform(sh_whiteblend, "u_alpha");
event_inherited();
image_speed = 0;
image_index = 0;
depth = -y + 10;
scr_material_pottery();
destroyDustAvailable = false;
inside_particles = 3781;
particles = [];
corpse_type = 663;
is_execute = -100;
birth_sprite = 14793;
death_sound = -4;
special_death_sound = 2518;
name = ds_list_find_value(global.inv_text, 86);
noise_receiver = scr_noise_receiver_make(id);
noise_receiver.faction_key = "Crawler";
noise_receiver.subfaction_key = noise_receiver.faction_key;
__dsDebuggerListClear(impact_sound);
ds_list_add(impact_sound, 547, 2465, 2268, 2213);

fromNoiseReceiver = function(arg0)
{
    if (is_execute == -100)
    {
        if (scr_chance_value(arg0 * 3))
            instance_destroy();
    }
};
