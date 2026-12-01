    if global.getsomeActive
    {
        var _spriteS = s_gui_UIP_takesome
		var arg2 = argument2
		var arg3 = argument3
        switch global.resolution
        {
            case "1280x720":
            case "1280x800":
                _spriteS = s_gui_UIP_takesome_small
                switch argument0.object_index
                {
                case o_container:
                case o_container_gold:
                case o_container_quiver:
				case o_container_sling_ammo:
                case o_container_backpack:
                case o_container_backpack_hunter:
                case o_container_backpack_alchemist:
                case o_container_backpack_small:
                case o_container_backpack_treasure:
                case o_container_backpack_medical:
                    argument2 += 1
                    argument3 -= 13
                    break
                case o_container_casket:
                case o_container_small_casket:
                case o_container_church_casket:
                    argument2 -= 1
                    argument3 -= 13
                    break
                case o_container_beltbag:
                case o_container_backpack_trapper:
                case o_container_backpack_burglar:
                    argument2 -= 3
                    argument3 -= 13
                    break
                }

                break
        }

        var _buttonS = scr_guiCreateInteractive(argument0, o_gui_UIP_getsome, argument1, arg2, (arg3 + 41))
        with (_buttonS)
        {	
            scr_buttonSpriteDataUpdate(_spriteS)
            hoverPlacementsArray = [2, 1, 8, 0, 0, 1, -8, 0]
            owner = other.id
        }
    }	