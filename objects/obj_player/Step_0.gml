  #region CONTROLES
	 var _right = keyboard_check(ord("D"));
	 var _left = keyboard_check(ord("A"));
	 var _up = keyboard_check(ord("W"));
	 var _down = keyboard_check(ord("S"));
 #endregion
 
 #region Movimentação
	 var _horizontal = _right - _left;
	 var _vertical = _down - _up;
	 var _alvoX = 0;
	 var _alvoY = 0;
 
	 if(_horizontal != 0 or _vertical !=0){
		 var _dir = point_direction(0, 0, _horizontal, _vertical);
		 _alvoX = lengthdir_x(spd, _dir);
		 _alvoY = lengthdir_y(spd, _dir);
	 }
 
	vel_x = lerp(vel_x, _alvoX, 0.25);
	vel_y = lerp(vel_y, _alvoY, 0.25);
 
	 x += vel_x;
	 y += vel_y;
	 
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