draw_texture_flush();
window_set_size(1280, 720);
gpu_set_texfilter(false);

enum gameState {
    INTRODUCTION,
    TUTORIAL,
	PUZZLE,
    GAME_RUNNING
}

global.state  = gameState.INTRODUCTION;
global.pause  = false;
global.dialog = false;
global.dialogsLoaded = false;
global.dialogs = {};
global.dialogConsumedClick = false;
global.cutscene = false;
global.cutscenesPlayed = {};
global.dialogoAnsiedade4Visto = false;
global.dialogoAnsiedade5Visto = false;
global.dialogoAnsiedade6Visto = false;
global.dialogoAnsiedade7Visto = false;
global.dialogoAnsiedade8Visto = false;
// flags de história
global.encontrouPapel    = false;
global.paperPassword     = "";
global.plateClean        = false;
global.brotherFound = false;
// gênero do protagonista e do irmão/irmã/irmane — "M" | "F" | "N"
// sobrescritos ao passar pela room rmGenderSelect
global.playerGender  = "M";
global.siblingGender = "M";


instance_create_depth(0, 0, 0, objCutsceneController);
if (!variable_global_exists("horseEscaped")) {
    global.horseEscaped = false;
}

// Carrega as configurações salvas do jogador.
scrLoadSettings();

// inicia a musica de fundo do jogo
musica_jogo_id = audio_play_sound(sndTesteMusica, 0, true);

// aplica o volune configurado
audio_sound_gain(
    musica_jogo_id,
    global.configuracoes.audio.volume_musica,
    0
);
if (!variable_global_exists("anxietyDefeated")) {
    global.anxietyDefeated = false;
}
