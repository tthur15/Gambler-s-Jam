if(!instance_exists(obj_Enemy)){
	wave_timer -= 1;

	if(wave_timer <= 0){
		wave_atual+=1;
		wave_timer = 120;
		if(wave_atual <= array_length(global.waves)){
			spawnWave(wave_atual)
		}
		else{
			
		}
	}
}