var _hovering = (point_distance(mouse_x,mouse_y,_ballX,_ballY) <= 17)

if (_hovering && mouse_check_button_pressed(mb_left)) {
	_dragging = true
} else if (mouse_check_button_released(mb_left)) {
	_dragging = false
}

if (_hovering || _dragging) {
	window_set_cursor(cr_drag)
} else {
	window_set_cursor(cr_default)
}

if (_dragging) {
	var _ang = point_direction(x,y,mouse_x,mouse_y)-90
	total = clamp(total+angle_difference(_ang, _lastAngle), -390, 30 + 360*(UPGRADE_AMOUNT-2))
} else {
	var _targ = angle_difference(0,total)
	total = lerp(total,total+_targ,.1)
}
_lastAngle = total

_ballX = x + lengthdir_x(90,total+90)
_ballY = y + lengthdir_y(90,total+90)

//show_debug_message(total)
var _selected = round(total/360) + 1
show_debug_message(_selected)