if (instance_exists(owner) && instance_exists(target))
{
    var _target = target;
    
    with (owner)
    {
        with (scr_hit_deformation(_target, 5660))
        {
            sprite_index = s_symphonyofpain_hit;
            image_xscale = other.image_xscale;
            visible = true;
            scr_audio_play_at(641);
        }
        
        var hit = scr_skill_attack();
        
        if (hit)
        {
            with (_target)
            {
                var _wound_stage = scr_wound_count();
                var _bleed_count = scr_instance_in_list(6043, buffs, 0);
                
                with (other.id)
                    scr_skill_change_KD_enemy("Symphony_of_Pain", -(_wound_stage + _bleed_count));
            }
        }
    }
}

event_inherited();
