event_inherited();

if(can_shoot){
	radialAttack(8,offset)
	can_shoot = false
	
	if(offset == 0){
		offset = 22.5;
	}
	else{
		offset = 0;
	}
	
	//Cooldown is in seconds
	alarm[0] = cooldown * game_get_speed(gamespeed_fps)
}