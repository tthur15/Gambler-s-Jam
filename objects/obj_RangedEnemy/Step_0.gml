//Inherit the parent event
event_inherited();

var _dist = point_distance(x, y, obj_player.x, obj_player.y);

if(_dist < alcance){
	if (can_shoot) {
		var _dir = point_direction(x, y, obj_player.x, obj_player.y)
		var _bullet = instance_create_layer(x, y, "Instances", obj_EnemyBullet,{
			direction: _dir,
			speed: 4,
			image_angle: _dir,
			image_xscale : 1.5,
			image_yscale : 1.5
		});
		can_shoot = false;
		//Cooldown is in seconds
		alarm[0] = cooldown * game_get_speed(gamespeed_fps)
	}
}
else{
	var _dir = point_direction(x,y,obj_player.x,obj_player.y)
	x += lengthdir_x(vel,_dir)
	y += lengthdir_y(vel,_dir)
}