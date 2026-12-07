function scr_escapeButtonListClear()
{
    with (o_escapeButtonController)
    {
        __dsDebuggerListClear(instancesList);
        __dsDebuggerListClear(eventsList);
        __dsDebuggerListClear(namesList);
    }
}
