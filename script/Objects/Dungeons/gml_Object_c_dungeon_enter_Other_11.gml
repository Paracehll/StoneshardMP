var isOpen = scr_globaltile_dungeon_get("dungeon_is_open");
var barrier = instance_nearest(x, y, o_entrance_barrier);
__show_debug_message("isOpen:" + string(isOpen));

with (barrier)
{
    visible = !isOpen;
    image_yscale = !isOpen ? 1 : 0;
}

image_yscale = isOpen ? 1 : 0;
visible = isOpen;
target = 188;
