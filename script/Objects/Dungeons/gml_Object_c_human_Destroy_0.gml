event_inherited();

if (is_full_destroy || is_corpse_spawn)
{
    if (!object_is_ancestor(object_index, o_bandit_dog_parent))
    {
        with (corpse)
            rotten_sprite = 8490;
    }
}
