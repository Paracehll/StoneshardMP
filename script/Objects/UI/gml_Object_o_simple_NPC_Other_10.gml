if (!ai_is_on)
    exit;

if (is_neutral)
{
    state = "work";
    step = 1;
}
else
{
    event_inherited();
}
