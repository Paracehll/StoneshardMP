event_inherited();
text = ds_list_find_index(global.speech_text, "exam_GuinnelHouse_apparatus01") + 1;
text = ds_list_find_value(global.speech_text, text);

scriptEvent = function()
{
    scr_rewards_lab_search();
    instance_destroy();
};
