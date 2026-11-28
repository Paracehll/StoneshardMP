with (o_Herbivore)
{
    if (grid_x == (other.x / 26) && grid_y == (other.y / 26))
    {
        if (state == "attack")
            instance_destroy_enemy_not_execute();
    }
}
