clc;
clear;
close all;

% Input bits
input_bits = [1 0 0 1 1];

% Shift registers
s1 = 0;
s2 = 0;

encoded_bits = [];

for i = 1:length(input_bits)

    b = input_bits(i);

    % Generator polynomials (7,5)
    g1 = mod(b + s1 + s2,2);
    g2 = mod(b + s2,2);

    encoded_bits = [encoded_bits g1 g2];

    % Shift registers update
    s2 = s1;
    s1 = b;
end

% Display table
encoded_pairs = reshape(encoded_bits,2,[])';

disp('Bit   Encoded');
for i = 1:length(input_bits)
    fprintf('%d      %d%d\n',input_bits(i),encoded_pairs(i,1),encoded_pairs(i,2));
end

% Plot
figure;

subplot(2,1,1);
stairs(input_bits,'LineWidth',2);
ylim([-0.2 1.2]);
grid on;
title('Input Bits');

subplot(2,1,2);
stairs(encoded_bits,'LineWidth',2);
ylim([-0.2 1.2]);
grid on;
title('Encoded Bits');