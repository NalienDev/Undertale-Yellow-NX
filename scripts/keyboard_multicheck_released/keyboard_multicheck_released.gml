function keyboard_multicheck_released(arg0)
{
    if (arg0 == 0 || arg0 == 13)
    {
        if (keyboard_check_released(vk_enter) || keyboard_check_released(ord("Z")) || keyboard_check_released(ord("Y")) || gamepad_any_button_check_released(global.button1) || gamepad_any_button_check_released(gp_shoulderr))
            return true;
    }
    
    if (arg0 == 1 || arg0 == 16)
    {
        if (keyboard_check_released(vk_shift) || keyboard_check_released(ord("X")) || gamepad_any_button_check_released(global.button2) || gamepad_any_button_check_released(gp_shoulderl))
            return true;
    }
    
    if (arg0 == 2 || arg0 == 17)
    {
        if (keyboard_check_released(vk_control) || keyboard_check_released(ord("C")) || gamepad_any_button_check_released(global.button3))
            return true;
    }
}
