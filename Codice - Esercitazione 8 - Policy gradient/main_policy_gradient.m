clear all
close all
clc

% initialize random seed
rng(123)

% parameters
numEpisodes = 600;
gamma = 1;
alp_theta = 1e-6;
alp_w = 1e-3;
beta = 1e-3;

% initialize the sytem at random
s = randn(2,1);

% determine the dimension of the weights
d_mu = length(feat_mu(s));
d_sigma = length(feat_sigma(s));
d_w = length(feat_v(s));

% initialize weights at random
theta_mu = randn(d_mu, 1);
theta_sigma = randn(d_sigma, 1);
w = randn(d_w, 1);

% mean reward
barR = 0;

% total return
totalReturn = zeros(numEpisodes,1);
% history of weights
theta_mu_history = zeros(d_mu,numEpisodes);
theta_sigma_history = zeros(d_sigma,numEpisodes);
w_history = zeros(d_w,numEpisodes);

% repeat over episodes
for e = 1:numEpisodes
    % save current values of weights
    theta_mu_history(:,e) = theta_mu;
    theta_sigma_history(:,e) = theta_sigma;
    w_history(:,e) = w;
    % generate initial state at random
    s = randn(2,1);
    % initialize I
    I = 1;
    % initialize isTerminal
    if norm(s) < 1e-3
        isTerminal = true;
    else
        isTerminal = false;
    end
    % proceed until termination
    while isTerminal == false
        % compute features of current state
        x_v = feat_v(s);
        % pick an action accordin to the distribution
        a = continuous_gaussian(s, theta_mu, theta_sigma);
        % apply action and measure next state and reward
        [sp, r, isTerminal] = environment(s, a);
        % update the total return
        totalReturn(e) = totalReturn(e) + I*r;
        % compute features for next state
        x_vp = feat_v(sp);
        if isTerminal
            % compute temporal difference error
            delta = r - barR - w'*x_v;
        else
            % compute temporal difference error
            delta = r - barR + gamma*w'*x_vp - w'*x_v;
        end
        % update barR
        barR = barR + beta*delta;
        % compute gradient of ln(pi)
        x_mu = feat_mu(s);
        x_sigma = feat_sigma(s);
        mu = theta_mu'*x_mu;
        sigma = exp(theta_sigma'*x_sigma);
        if isnan(mu) || isnan(sigma)
            error("Something went wrong")
        end
        gradlnpi_mu = (a - mu)/sigma^2*x_mu;
        gradlnpi_sigma = (((a - mu)^2)/sigma^2 - 1)*x_sigma;
        % perform the update
        theta_mu = theta_mu + alp_theta*I*delta*gradlnpi_mu;
        theta_sigma = theta_sigma + alp_theta*I*delta*gradlnpi_sigma;
        % update the eights of the value function
        w = w + alp_w*delta*x_v;
        if isTerminal == false
            % proceed to next state
            s = sp;
            I = gamma*I;
        end
    end
    % display total return
    disp(['Episode ', num2str(e), ' - ', num2str(totalReturn(e))]);
end


%% plot figures
figure()
subplot(2,1,1)
plot(totalReturn)

subplot(2,1,2)
plot(cumsum(totalReturn')./(1:length(totalReturn)))

figure()
subplot(3,1,1)
plot(1:numEpisodes, theta_mu_history)

subplot(3,1,2)
plot(1:numEpisodes,theta_sigma_history)


subplot(3,1,3)
plot(1:numEpisodes,w_history)