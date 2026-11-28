event_inherited();
culling = 2;

scriptEvent = function()
{
    with (scr_inventory_add_item(5135, o_inventory.id))
        audio_play_sound(drop_gui_sound, 4, 0);
    
    instance_destroy();
    
    with (o_church_reliquaryaltar)
        image_index = 1;
};

name = ds_list_find_value(global.inv_text, 93);
in_grid = true;
placelist = [0, 0];

customDestroy = function()
{
};

scr_cursorInteractionSpriteGeneric(2143);
