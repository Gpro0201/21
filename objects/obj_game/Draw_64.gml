/// DRAW GUI
draw_set_font(fnt_ui);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// helper local: desenha botão (3 parâmetros)
function ui_draw_button(r, label, enabled) {
    var a = enabled ? 1 : 0.4;
    draw_set_alpha(a);

    if (sprite_exists(spr_button)) {
        draw_sprite_stretched(spr_button, 0, r.x1, r.y1, r.x2 - r.x1, r.y2 - r.y1);
    } else {
        // fallback se o sprite não existir
        draw_roundrect(r.x1, r.y1, r.x2, r.y2, false);
    }

    draw_set_alpha(1);
    draw_text((r.x1 + r.x2)/2, (r.y1 + r.y2)/2, label);
}

var can_play = (global.game_state == "player");

// linhas 17 e 18: chamadas renomeadas
ui_draw_button(btn_hit,   btn_hit.label,   can_play);
ui_draw_button(btn_stand, btn_stand.label, can_play);

if (global.game_state == "resolve") {
    var p = score_hand(player_hand);
    var d = score_hand(dealer_hand);

    var result = "";
    if (p > 21)        result = "Você estourou! Dealer venceu.";
    else if (d > 21)   result = "Dealer estourou! Você venceu!";
    else if (p > d)    result = "Você venceu!";
    else if (p < d)    result = "Dealer venceu.";
    else               result = "Empate (push).";

    draw_text(640, 40, result);

    // linha 32: chamada renomeada
    ui_draw_button(btn_new, btn_new.label, true);
}
