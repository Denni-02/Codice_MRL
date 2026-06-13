function x = feat_v(s)
% feature for the value function
x = [s(1)^2; s(1)*s(2); s(2)^2; s(1); s(2); 1];