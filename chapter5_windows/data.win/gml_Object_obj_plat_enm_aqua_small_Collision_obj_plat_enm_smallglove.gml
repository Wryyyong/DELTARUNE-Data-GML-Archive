if (other.con != 2)
	exit;

flash_hurt(4235519);
hp -= 999;
hit = 1;
evadedirection = sign(x - other.x);

if (hp <= 0)
	instance_destroy();
