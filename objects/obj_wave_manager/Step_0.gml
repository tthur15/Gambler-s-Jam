if(!instance_exists(obj_Enemy)){
	wave_timer -= 1;
	
	if(wave_timer <= 0){
		wave+=1;
		wave_timer = 120;
		spawn_wave(3);
	}
}