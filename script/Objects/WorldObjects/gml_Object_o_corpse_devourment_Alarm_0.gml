if (scr_tile_distance(owner, target) == 0)
{
    var _name = scr_actionsLogGetNameSkill(id);
    
    with (owner)
    {
        other.x = x;
        other.y = y;
        scr_audio_play_at(75);
        scr_skill_set_animation(7740, "eatcorpce");
        scr_restore_hp(id, 0.33 * max_hp, _name);
        scr_restore_mp(id, 0.33 * max_mp, _name);
    }
    
    with (target)
        instance_destroy();
    
    instance_destroy();
}
else
{
    with (owner)
        scr_change_coordinat(other.target.x, other.target.y);
    
    alarm[0] = 5;
}
