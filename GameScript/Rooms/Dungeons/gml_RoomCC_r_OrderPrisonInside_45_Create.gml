voice_tag = "orderPrisonShoutInside";
name = ds_list_find_value(global.npc_constant_name, 144);
check_every_turn = true;
owner = 9341;

scriptEvent = function()
{
    if (!instance_exists(owner) || is_visible(owner) || scr_dialogue_complete("mercPrisonNoHelp") || scr_dialogue_complete("mercPrisonDropKeys") || scr_dialogue_complete("mercPrisonrReward"))
    {
        instance_destroy();
        exit;
    }
    
    voice_tag = "orderPrisonShoutInside";
    
    with (o_harpy)
    {
        if (visible)
        {
            if (scr_tile_distance(id, 9341) < VSN)
                other.voice_tag = "orderPrisonMercHarpy";
        }
    }
};
