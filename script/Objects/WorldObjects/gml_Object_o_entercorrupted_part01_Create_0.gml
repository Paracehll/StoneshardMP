event_inherited();
depth = -y;

if (room != r_p_CorruptedChurch || scr_locationRoomHasSaveData(scr_locationGenerateTag(), scr_locationRoomGenerateTag()))
{
    event_perform(ev_other, ev_animation_end);
}
else
{
    image_speed = 0;
    alarm[0] = room_speed * 2;
}
