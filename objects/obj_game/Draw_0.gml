/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
/// DRAW
draw_sprite_stretched(spr_table, 0, 0, 0, room_width, room_height);

var card_w = sprite_get_width(spr_card_front);
var gap    = 24;

// Dealer
var dx = 200, dy = 100;
draw_set_font(fnt_ui);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_text(dx, dy - 40, "Dealer");

for (var i = 0; i < array_length(dealer_hand); i++) {
    var face_up = (i != 1) || global.reveal_dealer; // 2ª virada
    draw_card(dealer_hand[i], dx + i*(card_w + gap), dy, face_up);
}

// Player
var px = 200, py = 360;
draw_text(px, py - 40, "Voce");
for (var j = 0; j < array_length(player_hand); j++) {
    draw_card(player_hand[j], px + j*(card_w + gap), py, true);
}

// Placar
var pscore = score_hand(player_hand);
var dscore = global.reveal_dealer ? score_hand(dealer_hand) : "?";
draw_text(px, py + 140, "Seus pontos: " + string(pscore));
draw_text(dx, dy + 140, "Dealer: " + string(dscore));
