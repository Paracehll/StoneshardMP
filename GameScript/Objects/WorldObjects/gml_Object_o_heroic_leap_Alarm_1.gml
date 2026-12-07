if (instance_exists(target) && instance_exists(owner))
{
    scr_skill_call_buff(6082, owner);
    targetX = target.x;
    targetY = target.y;
    scr_audio_play_at(choose(1995, 1996));
    distance = scr_tile_distance(owner, target);
}
