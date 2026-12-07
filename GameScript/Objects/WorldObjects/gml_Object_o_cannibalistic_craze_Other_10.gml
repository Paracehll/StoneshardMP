if (!instance_exists(o_player) || !instance_exists(o_controller))
{
    instance_destroy();
    exit;
}

var _name = scr_actionsLogGetNameSkill(id);

with (owner)
{
    scr_audio_play_at(409);
    other.x = x;
    other.y = y;
    scr_guiAnimation(88, 2);
    scr_restore_hp(id, 0.13 * max_hp, _name);
    scr_restore_mp(id, 0.26 * max_mp, _name);
    
    if (scr_chance_value(33))
        scr_effect_create(choose(6127, 6123, 6118, 6107), 9, id, id);
}

with (target)
    scr_corpseDestroy();

instance_destroy();
