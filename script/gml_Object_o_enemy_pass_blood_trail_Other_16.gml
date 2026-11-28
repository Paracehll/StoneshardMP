event_inherited();
var _can_create = false;

with (owner)
{
    if (xPreviousTurn != (x / 26) && yPreviousTurn != (y / 26))
    {
        with (instance_create_depth(xPreviousTurn * 26, yPreviousTurn * 26, 0, o_blood_puddle))
            owner = other.id;
    }
}
