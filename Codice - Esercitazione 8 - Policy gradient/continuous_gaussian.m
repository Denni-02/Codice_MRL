function a = continuous_gaussian(s, theta_mu, theta_sigma)
% pick gaussian action

% compute mean
x_mu = feat_mu(s);
x_sigma = feat_sigma(s);

% compute mean and std
mu = theta_mu'*x_mu;
sigma = exp(theta_sigma'*x_sigma);

% saturation
M = 1e0;

% get random action consistently with the given mean and std
a = min(max(mu + sigma*randn(1),-M),M);