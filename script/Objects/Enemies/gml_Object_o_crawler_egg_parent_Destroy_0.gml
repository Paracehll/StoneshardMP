event_inherited();
var _spr = sprite_index;
var _create_unit = true;
var _id = id;

if (HP < 1)
{
    _spr = __asset_get_index(sprite_get_name(sprite_index) + "_destroy");
    _create_unit = false;
    scr_audio_play_at(__asset_get_index(audio_get_name(special_death_sound) + "_destroy"));
}
else
{
    scr_audio_play_at(special_death_sound);
}

with (broke_inst)
{
    sprite_index = _spr;
    
    if (_create_unit)
    {
        with (scr_enemy_summon(_id.x, _id.y, 1578, _id.birth_sprite, 5376))
        {
            spawn_y = (_id.object_index == o_crawler_egg_motherlay) ? y : (y + 26);
            
            if (scr_pat_prototype(x, spawn_y))
            {
                if (!scr_pat_prototype(x + 26, spawn_y))
                    spawn_x = x + 26;
                else if (!scr_pat_prototype(x - 26, spawn_y))
                    spawn_x = x - 26;
            }
            
            depth = other.depth - 24;
            skip_turn = false;
            
            if (scr_isInFog(x, y, false, true))
                invisible = true;
        }
    }
}
