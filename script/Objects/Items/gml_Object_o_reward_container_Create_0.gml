event_inherited();
audio_play_sound(snd_dialog_reward_window_st_1, 2, 0);

with (o_dialogue)
    is_activate = false;

with (o_floor_target)
    can_move = false;

contentType = 4769;
image_speed = 0;
image_index = 0;
name = ds_list_find_value(global.inv_text, 20);
depth = -12100;
slider = -4;
script_array = -4;
__show_debug_message("SPRITE NAME CREATE: " + sprite_get_name(sprite_index));
scr_guiLayoutOffsetUpdate(id, -10000, -10000);

if (global.resolution == "1280x720" || global.resolution == "1280x800")
    acceptButton = scr_guiCreateInteractive(id, 6737, depth - 1, 121, 241);
else
    acceptButton = scr_guiCreateInteractive(id, 6737, depth - 1, 126, 245);

itemsContainer = scr_guiCreateContainer(id, 85, depth, adaptiveOffsetX, adaptiveOffsetY);
cellsContainer = scr_inventory_container_create(itemsContainer, 7);
scr_inventory_container_cells_add(id, cellsContainer, 5);
gold = 0;
Exp = 0;
is_execute = false;

with (o_inventory)
    event_user(2);

scr_characterMenuClose(true);

with (o_skillmenu)
    event_user(2);

with (o_attitudes_menu)
    event_user(2);

background = -4;
block_gui = scr_guiCreateSimple(id, 6850, depth);

with (block_gui)
    show_ui = false;

loot_list = __dsDebuggerListCreate();
alarm[0] = 1;
