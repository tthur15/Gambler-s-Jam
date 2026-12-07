// Inherit the parent event
event_inherited();

if (can_shoot) {
	var _dir = point_direction(x, y, obj_player.x, obj_player.y)
	var _bullet = instance_create_layer(x, y, "Instances", obj_EnemyBullet,{
		direction: _dir,
		speed: 6,
		image_angle: _dir
	});
	can_shoot = false;
	//Cooldown is in seconds
	alarm[0] = cooldown * game_get_speed(gamespeed_fps)
}