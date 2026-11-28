if (!is_execute)
{
    if (instance_exists(o_inv_contract_figurine))
    {
        image_speed = 1;
        instance_destroy(o_inv_contract_figurine);
        ds_map_replace(data, "is_quest_item", true);
        scr_notify("Delete_Stuff");
        scr_audio_play_at(701);
        scr_ressurection(100, 1, 1, false, true, 3);
        is_execute = true;
    }
    else
    {
        with (o_player)
            scr_random_speech("unholyAltarNoRelic", 100);
    }
}
