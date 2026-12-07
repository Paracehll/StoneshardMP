if (!instance_exists(owner))
    exit;

var hit = 0;

if (target.object_index != o_skill_aoe_zone)
{
    with (owner)
    {
        hit = scr_skill_attack("2hsword");
        
        if (hit)
        {
            with (other.target)
            {
                with (scr_guiAnimation(1766, 1, 1, 0))
                    scr_set_lt();
            }
        }
    }
    
    if (hit)
        scr_skill_create_impact(target.x, target.y);
}
