if !ds_list_empty(afterimages)
{
    for (var i = 0; i < ds_list_size(afterimages); i++)
    {
        with ds_list_find_value(afterimages, i)
        {
            switch type
            {   
                case afterimagetype.blur:
                case afterimagetype.selectcolor:
				case afterimagetype.coloradd:
				case afterimagetype.dreamAttack:
				case afterimagetype.redemPound:
					image_alpha -= type == afterimagetype.blur ? 0.15 : 0.05
                    if image_alpha <= 0
                    {
                        with other
                        {
                            ds_list_delete(afterimages, i)
                            i--
                        }
                    }
                    break
				case afterimagetype.crashMach:
                case afterimagetype.dreamMach:
				case afterimagetype.redemMach1:
				case afterimagetype.redemMach2:
				case afterimagetype.twistMach1:
				case afterimagetype.twistMach2:
                    for (var r = 0; r < array_length(alarmm); r++)
                    {
                        if alarmm[r] >= 0
                            alarmm[r]--
                    }
                    if alarmm[1] == 0
                    {
                        image_alpha = 0
                        alarmm[2] = 2
                    }
                    if alarmm[2] == 0
                    {
                        image_alpha = 1
                        alarmm[2] = 2
                    }
                    if alarmm[0] == 0
                    {
                        with other
                        {
                            ds_list_delete(afterimages, i)
                            i--
                        }
                    }
                    break
                default:
                    for (var r = 0; r < array_length(alarmm); r++)
                    {
                        if alarmm[r] >= 0
                            alarmm[r]--
                    }
                    visible = other.blink
                    if alarmm[0] == 0
                        fadeout = true
                    alpha = clamp(alpha, 0, 0.65)
                    if fadeout
                    {
                        fadeoutAlpha = approach(fadeoutAlpha, 0, 0.15)
                        if fadeoutAlpha == 0
                        {
                            with other
                            {
                                ds_list_delete(afterimages, i)
                                i--
                            }
                        }
                    }
                    break
            }
        }
    }
}
