spr = default_sprite;
event_inherited();

if (is_full_destroy)
{
    if (!object_is_ancestor(object_index, o_bandit_dog_parent))
    {
        var _count = 0;
        
        with (o_Bandit)
        {
            if (id != other.id && !object_is_ancestor(object_index, o_bandit_dog_parent) && scr_tile_distance(id, other.id) <= other.VSN && state == "attack")
            {
                if (_count >= 1)
                {
                    scr_random_speech("deathAlliesBandit", -4, id);
                    break;
                }
                
                _count++;
            }
        }
    }
}
