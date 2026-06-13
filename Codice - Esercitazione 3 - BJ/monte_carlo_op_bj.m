clear all
close all
clc

% random seed
rng(1)

% minimum number of visits required
minVisits = 1000;
% tolerance for convergence
toll = 8e-2;
% update step
alpha = 1e-3;
% epsilon parameter
epsilon = 0.1;

% discount factor
gamma = 1;
% number of hands available
numHands = 10; %12-21
% number of dealers hand available
numDealer = 10; %1-10
% usable ace?
numUsableAce = 2; %0-1

% dimension of state space
S = numHands*numDealer*numUsableAce;

% dimension of action space
A = 2;

% initialize policy
policy = randi(A,[S,1]);

% initialize value_previous
value_previous = -ones(S,1);

while true
    % initialize Q
    Q = zeros(S,A);
    % initialize the number of times a state action pair has been visited
    N = zeros(S,A);
    % initialize the sum of importance factors
    C = zeros(S,A);
    % Monte Carlo policy evaluation
    while min(min(N)) < minVisits
        % exploring start
        s0 = randi(S);
        a0 = randi(A);
        % take first action
        [s1, r1] = bj(s0,a0);
        % record of history of single epsiode
        states = [s0,s1];
        actions = a0;
        rewards = r1;
        s = s1;
        % generate episode following b
        while s ~= -1 %until termination
            a = randi(A); % take random action as behavioral policy
            [sp, r] = bj(s, a);
            states = [states, sp];
            actions = [actions, a];
            rewards = [rewards, r];
            s = sp; % update state
        end
        % remove terminal state
        states = states(1:end-1); % the last state is always -1;
        % length episode
        T = length(states);
        % initialize return
        G = 0;
        % initilize the importance factor at 1
        W = 1;
        for t = T:-1:1
            % update return
            G = gamma*G + rewards(t);
            % update the sum of importance factors
            C(states(t),actions(t)) = C(states(t),actions(t)) + W;
            % update the number of visit of the state action pair
            N(states(t),actions(t)) = N(states(t),actions(t)) + 1;
            % update the corresponding entry of Q
            Q(states(t),actions(t)) = Q(states(t),actions(t)) + ...
                (W/C(states(t),actions(t)))*(G-Q(states(t),actions(t)));
            % check if the action is the one guided by pi
            if actions(t) ~= policy(states(t))
                break;
            else
                W = W/(1/2);
            end
        end
    end
    % estimate the value function
    value = zeros(S,1);
    for s = 1:S
        value(s) = Q(s,policy(s));
    end
    
    % update the policy
    policy_p = zeros(S,1);
    for s = 1:S
        policy_p(s) = find(Q(s,:) == max(Q(s,:)), 1,'first');
    end
    
    if norm(value - value_previous, Inf) < toll
        break;
    else
        disp(norm(value - value_previous, Inf));
        disp(norm(policy_p - policy, 1));
    end

    % use the new policy
    policy = policy_p;
    % propage the previous value
    value_previous = value;
end

%% plot the optimal policy
usableAce = 0;
hands = zeros(numHands,numDealer);
dealers = zeros(numHands,numDealer);
pistar = zeros(numHands,numDealer);
valuestar = zeros(numHands,numDealer);
for hand = 1:numHands
   for dealer = 1:numDealer
        hands(hand, dealer) = hand + 11;
        dealers(hand, dealer) = dealer;
        s = sub2ind([10, 10, 2],hand, dealer, usableAce + 1);
        pistar(hand,dealer) = policy(s);
        valuestar(hand,dealer) = value(s);
   end
end

figure()
contourf(hands, dealers, pistar, [1, 2])

figure()
surf(hands, dealers, valuestar)