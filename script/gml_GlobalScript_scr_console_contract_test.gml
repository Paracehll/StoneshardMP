function scr_console_contract_test(arg0)
{
    if (global.contract_test)
    {
        global.contract_test = false;
        scr_console_output_list("contract test test mode off", red);
    }
    else
    {
        global.contract_test = true;
        scr_console_output_list("contract test test mode is ON", green);
    }
}
