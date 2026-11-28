depth = -y + 30;
image_speed = 0;

if (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_EnterGuinnelHouse") >= 0)
{
    visible = true;
    image_index = image_number - 1;
}
