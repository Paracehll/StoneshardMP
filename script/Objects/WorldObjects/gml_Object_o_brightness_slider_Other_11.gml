event_inherited();
value = math_precision(value, 2);

with (guiParent)
{
    valueLeft = 0;
    valueLeftDraw = false;
    valueRight = math_round(other.value * 100);
    valueRightDraw = true;
}
