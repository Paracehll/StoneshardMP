scr_atlasRenderSurfacesValidate();

if (alarm[0] == -1)
{
    scr_atlasRenderCleanUp(2);
    alarm[0] = room_speed * 60;
}
