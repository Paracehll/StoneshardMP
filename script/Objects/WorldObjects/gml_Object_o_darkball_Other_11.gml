if (instance_exists(target))
{
    var dir = direction;
    
    with (scr_skill_create_impact(target.x, target.y, 14319))
        scr_audio_play_at(choose(1967, 1968, 1969, 1970));
    
    repeat (4 + irandom(5))
    {
        repeat (irandom(3))
        {
            var dir2 = random_range(30, -30);
            var spd2 = random(12);
            
            with (instance_create_depth(target.x + irandom_range(5, -5), target.y + irandom_range(5, -5), 0, o_firecarry))
            {
                speed = 5 + random(8);
                direction = dir + dir2;
            }
        }
    }
}
