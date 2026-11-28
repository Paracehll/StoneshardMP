if (MP_Restoration)
{
    var _MP = MP_Restoration;
    var _name = scr_id_get_name(id);
    
    with (owner)
    {
        with (scr_guiAnimation(15501, 1, 1, 0))
        {
            scr_set_lt();
            scr_audio_play_at(2279);
        }
        
        scr_restore_mp(id, _MP, _name);
    }
}
else
{
    scr_restore_hp(target, HP_Restoration);
}

MP_Restoration = 0;
HP_Restoration = 0;
