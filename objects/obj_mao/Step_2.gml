if(instance_exists(obj_player)){
	var _dir = point_direction(obj_player.x, obj_player.y, mouse_x, mouse_y);
	
	x = obj_player.x + lengthdir_x(12, _dir);
	y = obj_player.y + lengthdir_y(12, _dir);
}