var _hovering = (point_distance(mouse_x,mouse_y,_ballX,_ballY) <= 17)

if (_hovering && mouse_check_button_pressed(mb_left)) {
	_dragging = true
} else if (mouse_check_button_released(mb_left)) {
	_dragging = false
}

if _hovering {
	window_set_cursor(cr_drag)
} else {
	window_set_cursor(cr_default)
}

if (_dragging) {
	_ang = point_direction(x,y,mouse_x,mouse_y)
} else {
	_ang = lerp(_ang,90,.1)
}

_ballX = x + lengthdir_x(90,_ang)
_ballY = y + lengthdir_y(90,_ang)

//------------------------------------------------------

total += angle_difference(_ang, _lastAngle)
_lastAngle = _ang

//show_debug_message(total)