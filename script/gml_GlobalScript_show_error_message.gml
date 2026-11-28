function show_error_message(arg0, arg1)
{
    show_message("[!] " + arg0 + " [!]\n\n" + arg1 + "\n\n" + "OS: " + ((os_type == os_windows) ? "Windows" : "Linux") + " (" + string(os_version) + ")" + "\n" + "Game Version: " + string("0.9.4.25") + " (compiler " + global.slotsCompiler + ", modbranch " + string(global.is_running_modded) + ", rich presence on" + ")" + "\n\n" + "Make a screenshot and report your recent actions on Discord or Steam, thank you!");
}
