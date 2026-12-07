if(mouse_check_button_pressed(mb_left)){
	var _tiro = instance_create_layer(x, y, "Instances", obj_tiro);
	
	var _dir = point_direction(x, y, mouse_x, mouse_y);
	
	_tiro.direction = _dir
	_tiro.speed = 6;
	_tiro.image_angle = _dir;
}