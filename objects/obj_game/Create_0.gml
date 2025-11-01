/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
/// CREATE (obj_game)
randomize();

global.game_state     = "init";
global.reveal_dealer  = false;

// Botões (coords em GUI)
btn_hit   = {x1: 880,  y1: 560, x2: 1080, y2: 616, label: "HIT"};
btn_stand = {x1: 1100, y1: 560, x2: 1300, y2: 616, label: "STAND"};
btn_new   = {x1: 980,  y1: 620, x2: 1260, y2: 676, label: "NOVO JOGO"};

// Mãos (arrays)
player_hand = [];
dealer_hand = [];

// ===== Baralho =====
deck = [];

function make_deck() {
    var _d = [];
    for (var s = 0; s < 4; s++) {
        for (var r = 1; r <= 13; r++) {
            array_push(_d, {rank: r, suit: s});
        }
    }
    return _d;
}

function shuffle_deck(ref_deck) {
    var n = array_length(ref_deck);
    for (var i = n - 1; i > 0; i--) {
        var j = irandom(i);
        var tmp = ref_deck[i];
        ref_deck[i] = ref_deck[j];
        ref_deck[j] = tmp;
    }
}

// Retorna 1 carta do topo (e remove do deck)
function deal_card() {
    if (array_length(deck) <= 0) {
        deck = make_deck();
        shuffle_deck(deck);
    }
    var idx = array_length(deck) - 1;
    var c   = deck[idx];
    array_resize(deck, idx); // remove última
    return c;
}

// Pontuação com Ás valendo 1 ou 11
function score_hand(hand_array) {
    var total = 0, aces = 0, n = array_length(hand_array);
    for (var i = 0; i < n; i++) {
        var r = hand_array[i].rank;
        if (r >= 10) total += 10;  // 10,J,Q,K
        else if (r == 1) { total += 1; aces += 1; } // Ás
        else total += r; // 2..9
    }
    while (aces > 0 && total + 10 <= 21) { total += 10; aces -= 1; }
    return total;
}

function suit_sprite(s) {
    if (s == 0) return spr_suit_club;
    if (s == 1) return spr_suit_spade;
    if (s == 2) return spr_suit_heart;
    return spr_suit_diamond;
}

function rank_text(r) {
    switch (r) {
        case 1:  return "A";
        case 11: return "J";
        case 12: return "Q";
        case 13: return "K";
        default: return string(r);
    }
}

// Desenha 1 carta
function draw_card(card, xx, yy, face_up) {
    var cw = sprite_get_width(spr_card_front);
    var ch = sprite_get_height(spr_card_front);

    if (!face_up) { draw_sprite(spr_card_back, 0, xx, yy); return; }

    draw_sprite(spr_card_front, 0, xx, yy);

    var rtxt   = rank_text(card.rank);
    var suitSp = suit_sprite(card.suit);

    // Cor do texto conforme naipe (♥ ♦ vermelho, ♣ ♠ preto)
    var txt_col = (card.suit >= 2) ? c_red : c_black;

    draw_set_font(fnt_card);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(txt_col);

    // canto superior
    draw_text(xx + 8, yy + 6, rtxt);
    draw_sprite(suitSp, 0, xx + 8, yy + 26);

    // centro
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(xx + cw/2, yy + ch/2 - 6, rtxt);
    draw_sprite(suitSp, 0, xx + cw/2 - 12, yy + ch/2 + 6);

    draw_set_color(c_white);
}

// Util
function point_in_rect(px, py, r) {
    return (px >= r.x1 && px <= r.x2 && py >= r.y1 && py <= r.y2);
}

function new_round() {
    deck = make_deck();
    shuffle_deck(deck);
    player_hand = [];
    dealer_hand = [];
    global.reveal_dealer = false;

    // 2 cartas p/ cada (segunda do dealer virada)
    array_push(player_hand, deal_card());
    array_push(dealer_hand, deal_card());
    array_push(player_hand, deal_card());
    array_push(dealer_hand, deal_card());

    global.game_state = "player";
}

// Começa
global.game_state = "deal";
