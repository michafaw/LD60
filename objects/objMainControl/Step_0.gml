//live_auto_call;


if (keyboard_check_pressed(vk_escape) || mouse_check_button_pressed(mb_right)) {
	room_goto(roomTitle);
} else if (keyboard_check_pressed(vk_backspace)) {
	room_restart();
}




if (keyboard_check_pressed(vk_right)) {
	global.currentDelta *= 2.0;
} else if (keyboard_check_pressed(vk_left)) {
	global.currentDelta /= 2.0;
} else if (keyboard_check_pressed(vk_up)) {
	global.currentDelta = global.baseDelta;
}

// Debug overlay keys (1 for cells, 2 for mouse)
if (keyboard_check_pressed(ord("1"))) {
	global.show_debug_cell_info = !global.show_debug_cell_info;
}
if (keyboard_check_pressed(ord("2"))) {
	global.show_debug_mouse_info = !global.show_debug_mouse_info;
}
if (keyboard_check_pressed(ord("3"))) {
	global.show_debug_debug_text = !global.show_debug_debug_text;
}
