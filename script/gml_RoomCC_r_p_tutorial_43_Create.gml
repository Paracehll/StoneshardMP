scriptEvent = function()
{
    with (o_catacombs_lever)
    {
        image_speed = 1;
        scr_audio_play_at(1205);
    }
    
    with (284697)
        alarm[0] = room_speed;
    
    scr_quest_next_target("Escape the Dungeon");
    instance_destroy();
};
