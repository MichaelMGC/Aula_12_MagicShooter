
// criando função para controles do player
#region Variaveis
vel = 2
#endregion
#region Metodos
controle_hero = function(){
	// estabelecendo todos os inputs
	var _cima, _baixo, _dir, _esq, _conjurar
	// anexando cada um a uma tecla
	_cima = keyboard_check(ord("W")) or keyboard_check(vk_up)
	_baixo = keyboard_check(ord("S")) or keyboard_check(vk_down)
	_dir = keyboard_check(ord("D")) or keyboard_check(vk_right)
	_esq = keyboard_check(ord("A")) or keyboard_check(vk_left)
	_conjurar = keyboard_check(vk_space) or mouse_check_button(mb_left)
	// e dando comando para a tecla
	// 0 - 0 = 0;
	// 1 - 0 = 1*vel;
	// 0 - 1 = -1*vel;
	// 1 - 1 = 0;
	var  _velh = (_dir - _esq) * vel
	x+=_velh;
	var _velv = (_baixo - _cima )*vel
	y+=_velv;
	
	if (_conjurar){
		instance_create_layer(x,y,"Instances",obj_fireboll)
	}
}
#endregion