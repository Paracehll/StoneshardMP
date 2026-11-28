var _exist = false;

with (object_index)
{
    if (id != other.id && owner == other.owner)
    {
        if (stage < max_stage)
            stage += other.stage;
        
        _exist = true;
    }
}

if (_exist)
{
    destroy_anim = false;
    actionsLogDrop = false;
    instance_destroy();
    exit;
}
