event_inherited();

if (!is_load && object_index != o_db_tired03 && is_player(target))
{
    if (scr_atr("classKey") == "Dervish")
        scr_random_speech("fatigueMahir");
}
