event_inherited();

if (instance_number(object_index) == 1)
{
    with (o_b_ascension)
        instance_destroy();
    
    scr_globaltile_dungeon_set("ascension_has_ended", true);
}
