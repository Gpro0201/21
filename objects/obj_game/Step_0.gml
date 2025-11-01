/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor
/// STEP
switch (global.game_state) {
    case "deal":
        new_round();
        break;

    case "player":
        if (mouse_check_button_pressed(mb_left)) {
            var mx = device_mouse_x_to_gui(0);
            var my = device_mouse_y_to_gui(0);

            if (point_in_rect(mx, my, btn_hit)) {
                array_push(player_hand, deal_card());
                if (score_hand(player_hand) > 21) {
                    global.reveal_dealer = true;
                    global.game_state = "resolve";
                }
            } else if (point_in_rect(mx, my, btn_stand)) {
                global.game_state = "dealer";
            }
        }
        break;

    case "dealer":
        global.reveal_dealer = true;
        var d = score_hand(dealer_hand);
        if (d < 17) {
            array_push(dealer_hand, deal_card());
        } else {
            global.game_state = "resolve";
        }
        break;

    case "resolve":
        if (mouse_check_button_pressed(mb_left)) {
            var mx = device_mouse_x_to_gui(0);
            var my = device_mouse_y_to_gui(0);
            if (point_in_rect(mx, my, btn_new)) {
                global.game_state = "deal";
            }
        }
        break;
}
