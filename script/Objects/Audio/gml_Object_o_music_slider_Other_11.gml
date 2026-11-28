event_inherited();

with (guiParent)
{
    valueLeft = 0;
    valueLeftDraw = false;
    valueRight = math_round(other.value * 100);
    valueRightDraw = true;
}
