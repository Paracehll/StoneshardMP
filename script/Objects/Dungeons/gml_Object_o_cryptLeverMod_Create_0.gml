event_inherited();
name = ds_list_find_value(global.inv_text, 88);
depth = -y - 10;

scriptEvent = function()
{
    with (o_cryptlever)
    {
        image_speed = 1;
        scr_audio_play_at(1205);
    }
    
    scr_globaltile_dungeon_set("cageOpend", 1);
    
    with (o_entranceCage)
        instance_destroy();
    
    with (o_dungeon_stairs_up)
        image_index = 1;
    
    instance_destroy();
};

in_grid = true;
placelist = [0, 2];

if (scr_globaltile_dungeon_get("cageOpend") == 1)
    instance_destroy();
