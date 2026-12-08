event_inherited();

if(can_shoot){
	for (var _angulo = 0; _angulo < 360; _angulo +=45){
		
		var angulo_ = _angulo + offset;
		
		var _bullet = instance_create_layer(x, y, "Instances", obj_EnemyBullet,{
			direction: angulo_,
			speed: 3,
			image_angle: angulo_,
			image_xscale: 1.8,
			image_yscale: 1.8
		});
		can_shoot = false;
	}
	if(offset == 0){
		offset = 22.5;
	}
	else{
		offset = 0;
	}
	
	//Cooldown is in seconds
	alarm[0] = cooldown * game_get_speed(gamespeed_fps)
}