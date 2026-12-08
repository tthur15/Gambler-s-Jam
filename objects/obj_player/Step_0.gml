  #region CONTROLES
	 var _right = keyboard_check(ord("D"));
	 var _left = keyboard_check(ord("A"));
	 var _up = keyboard_check(ord("W"));
	 var _down = keyboard_check(ord("S"));
 #endregion
 
 #region Movimentação
	 var _horizontal = _right - _left;
	 var _vertical = _down - _up;
	var _velX = 0;
	var _velY = 0;
	
	 if(_horizontal != 0 or _vertical !=0){
		 var _dir = point_direction(0, 0, _horizontal, _vertical);
		 _velX = lengthdir_x(spd, _dir);
		 _velY = lengthdir_y(spd, _dir);
	 }
 
	 move_and_collide(_velX, _velY, obj_wall);
	 
	 if(_vertical > 0){
		 image_index = 0;
	 }
	 else if(_vertical < 0){
		 image_index = 2;
	 }
	 else if (_horizontal !=0){
		 image_index = 1 ;
		 image_xscale = sign(_horizontal);
	 }
 #endregion
 
 if(invencivel >0) invencivel -=1;
 
 if(hp<=0) room_restart();