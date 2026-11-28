event_inherited();

if (scr_locationRoomHasSaveData(scr_locationGenerateTag(), scr_locationRoomGenerateTag()))
{
    event_perform(ev_other, ev_animation_end);
}
else
{
    image_speed = 0;
    alarm[0] = room_speed * 2;
    alarm[1] = 1;
    
    with (o_cutscene_controller)
        event_user(0);
}
