event_inherited();
text = ds_list_find_index(global.speech_text, "exam_GuinnelHouse_table") + 1;
text = ds_list_find_value(global.speech_text, text);
text2 = ds_list_find_index(global.speech_text, "guinnelVerrenComment01") + 1;
text2 = ds_list_find_value(global.speech_text, text2);
placelist = [0, 0, 0, -1, 0, -2];

scriptEvent = function()
{
    scr_rewards_lab2_search();
};
