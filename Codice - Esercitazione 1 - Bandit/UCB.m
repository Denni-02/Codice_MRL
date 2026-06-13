% clean workspace
clear all
close all
clc

% fix random number generation
rng(1)

% define action space
A = 5;

% upper confidence bound
c = 100; % governs how exploratory are chosen

% length of the experiment
experiment_length = 1e4;

% estimate of action values
% actionValues = zeros(A, experiment_length); % uniform initialization
% optimistic initialization
actionValues = zeros(A, experiment_length); 
actionValues(:,1) = 0*ones(A,1);

% number of times an action has been taken
actionNumber = zeros(A, experiment_length);

% action taken
actions = zeros(1, experiment_length);
rewards = zeros(1, experiment_length);

% decreasing step size
for t = 2:experiment_length
    
    % extended function q
    q_ext = actionValues(:, t-1) ...
        + c*sqrt(log(t-1)./(actionNumber(:,t-1) + 1));
    % choose greedy actions
    greedy = find(q_ext == max(q_ext));
    % take random action among the greedy one
    a = greedy(randi(length(greedy))); 

    % save action taken
    actions(t) = a;

    % apply action to bandit and measure reward
    r = bandit_ti(a);

    % save reward gained
    rewards(t) = r;

    % update estimate of actions
    actionNumber(:, t) = actionNumber(:, t-1);
    actionValues(:, t) = actionValues(:, t-1);

    actionNumber(a, t) = actionNumber(a, t) + 1;
    % decreasing step size
    step_size = 1/actionNumber(a, t);
    % % constant step size
    % step_size = 0.01;
    error = r - actionValues(a, t);
    actionValues(a, t) = actionValues(a, t) + step_size*error;
end

figure()
tiledlayout(3,1,"TileSpacing","compact")

ax1 = nexttile();
plot(actionNumber')
legend('1','2','3','4','5')

ax2 = nexttile();
plot(actionValues')
legend('1','2','3','4','5')


ax3 = nexttile();
plot(cumsum(rewards))