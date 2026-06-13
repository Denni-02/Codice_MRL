function [sp, r] = bj(s, a)
% simulated model for black jack

% map states to cars
[hand, dealer, usableAce] = ind2sub([10, 10, 2], s);
hand = hand + 11; % it must be in 12-21
usableAce = usableAce-1; % must be Boolean 0-1

% action can be 1 = stick or 2 = hit
if a == 1
    % check if dealer has an usable ace
    if dealer == 1
        usableAceDealer = 1;
    else
        usableAceDealer = 0;
    end
    % if dealer shows an ace, it values 11
    if dealer == 1
        dealer = 11;
    end
    % dealer continue playing until reaches 17
    while dealer < 17
        % pick a random card
        card = min(randi(13),10);
        if card == 1
            % if the ace can be valued 11 make it value 11 and the dealer
            % has a usable ace
            if dealer + 11 <= 21
                dealer = dealer + 11;
                usableAceDealer = 1;
            % otherwise the ace must be valued 1 and if he already an ace
            % it may be usable or not
            else
                dealer = dealer + 1;
            end
        else
            % update dealers hand
            dealer = dealer + card;
            % if the sum of cards is larger than 10 and the dealer does
            % burst make the ace value 1 but it is not usable
            if dealer > 21 && usableAceDealer
                dealer = dealer - 10;
                usableAceDealer = 0;
            end
        end
        % check if the dealer went burst
        if dealer > 21
            sp = -1; % terminal state
            r = 1; % the player won
        else
            % check who has the larger hand
            if hand > dealer
                sp = -1;
                r = 1; % the player won
            else
                sp = -1;
                r = -1; % the player lost
            end
        end

    end
elseif a == 2
    % dealer remains the same
    % pick a random card for the player
    % same update logic for the dealer
    card = min(randi(13), 10);
    if card == 1
        if hand + 11 <= 21
            hand = hand + 11;
            usableAce = 1;
        else
            hand = hand + 1;
        end
    else
        hand = hand + card;
        if hand > 21 && usableAce
            hand = hand - 10;
            usableAce = 0;
        end
    end
    % check if the player went bust
    if hand > 21
        sp = -1; % terminal state
        r = -1; % the player lost
    else
        % determine next state
        sp = sub2ind([10, 10, 2],hand - 11, dealer, usableAce + 1);
        r = 0;
    end
else
    error('Not an admissible action')
end
