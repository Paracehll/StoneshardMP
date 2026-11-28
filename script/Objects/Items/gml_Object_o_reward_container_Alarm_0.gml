if (!Exp)
    image_index = 1;

scr_guiLayoutOffsetUpdate(id, (global.cameraWidth - sprite_width) / 2, (global.cameraHeight - sprite_height - ((image_index == 1) * 49)) / 2);
background = scr_guiCreateSimple(global.guiBaseContainerVisible, 4667, depth + 1);

with (o_inv_slot)
{
    if (owner == other.id)
        ds_list_add(other.loot_list, id);
}
