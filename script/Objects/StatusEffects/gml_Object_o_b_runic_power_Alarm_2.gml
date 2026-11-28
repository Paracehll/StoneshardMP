event_inherited();

if (scr_passive_skill_is_open(6540, owner))
    max_stage = 4;

var _exist = false;

with (o_b_runic_power)
{
    if (id != other.id)
    {
        if (owner == other.owner)
        {
            if (stage < other.max_stage)
                stage += other.stage;
            
            _exist = true;
        }
    }
}

if (_exist)
{
    destroy_anim = false;
    actionsLogDrop = false;
    instance_destroy();
    exit;
}

event_user(5);
