with (scr_instance_exists_in_list(1243, owner.buffs))
{
    embrace_murk_effect = scr_onUnitEffectDestroy(embrace_murk_effect, false);
    instance_destroy();
}

with (owner)
{
    scr_movementDust(11979);
    var _proselyte_index = string_digits(sprite_get_name(default_sprite));
    spr = sprite_get_index("s_Murkstrike_proselyte" + _proselyte_index, spr);
    
    if (object_index == o_proselyte_nakkatar)
        spr = 1632;
    
    scr_audio_play_at(2443);
    sprite_index = spr;
}
