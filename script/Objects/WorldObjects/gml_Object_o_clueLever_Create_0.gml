event_inherited();

scriptEvent = function()
{
    with (o_GwynellsHouseHidden)
    {
        image_speed = 1;
        scr_audio_play_at(2259);
    }
    
    with (o_GwynellHouseSecretCellar)
        image_xscale = 1;
    
    with (o_cutscene_controller)
        event_user(0);
};

in_grid = true;
placelist = [0, 0];

customDestroy = function()
{
};
