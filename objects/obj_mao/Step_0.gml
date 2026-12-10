if(mouse_check_button_pressed(mb_left)){
	var _tiro = instance_create_layer(x, y, "Instances", obj_tiro);
	
	var _dir = point_direction(x, y, mouse_x, mouse_y);
	
	_tiro.direction = _dir;
	_tiro.speed = 6;
	_tiro.image_angle = _dir;
	
	if(global.tiro_triplo){
		var _tiro_left = instance_create_layer(x, y, "Instances", obj_tiro);
		_tiro_left.direction = _dir - 15;
		_tiro_left.speed = 6;
		_tiro_left.image_angle = _dir - 15;
		
		var _tiro_right = instance_create_layer(x, y, "Instances", obj_tiro);
		_tiro_right.direction = _dir + 15;
		_tiro_right.speed = 6;
		_tiro_right.image_angle = _dir + 15;
	}
}