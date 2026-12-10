if(!array_contains(other.inimigos_atingidos, id)){
	hp-=2;
	flash = 4;
	
	array_push(other.inimigos_atingidos, id);
	
	if(array_length(other.inimigos_atingidos) >= global.tiro_perfurante){
		instance_destroy(other);
	}
}