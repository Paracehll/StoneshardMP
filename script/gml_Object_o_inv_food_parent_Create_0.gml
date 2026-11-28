event_inherited();
image_speed = 0;
i_index = 0;
is_drawning = true;
matatype = "heal";
slot = "heal";
empty = false;
drop_gui_sound = 1093;
pickup_sound = 1092;
duration = 0;
chance = 0;
Diet = 0;
identified = true;
ds_map_replace(data, "identified", identified);
can_change = true;

if (string_count("_rot", object_get_name(object_index)) != 0)
    can_change = false;
