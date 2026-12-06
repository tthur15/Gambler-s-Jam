 #region CONTROLES
	 right = keyboard_check(ord("D"));
	 left = keyboard_check(ord("A"));
	 up = keyboard_check(ord("W"));
	 down = keyboard_check(ord("S"));
 #endregion
 
 #region Movimentação
	 var horizontal = right - left;
	 var vertical = down - up;
 
	 if(horizontal != 0 or vertical !=0){
		 var dir_ = point_direction(0, 0, horizontal, vertical);
		 vel_x = lengthdir_x(spd, dir_);
		 vel_y = lengthdir_y(spd, dir_);
	 }
	 else{
		 vel_x = 0;
		 vel_y = 0;
	 }
 
	 x += vel_x;
	 y += vel_y;
 #endregion