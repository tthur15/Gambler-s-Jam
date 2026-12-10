wave_atual = 1;
wave_timer = 120;

waves[1] = [3, 0, 0];
waves[2] = [5, 0, 0];
waves[3] = [0, 2, 0];
waves[4] = [3, 2, 0];
waves[5] = [5, 4, 0];
waves[6] = [5, 4, 1];
waves[7] = [7, 6, 2];
waves[8] = [10, 8, 4];

var _dados = waves[wave_atual];
spawnWave(_dados[0], _dados[1], _dados[2]);