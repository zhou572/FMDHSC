function [H] = label2idcmat(label)
% input: label = [2, 1, 3, 2];
% output: H = [0, 1, 0, 0;
%              1, 0, 0, 1;
%              0, 0, 1, 0];
% label = round(label);
nSmp = length(label);
if (min(label)==0)
    label = label+1;
end
nClass = length(unique(label));
H = zeros(nClass, nSmp);
for nsmp_idx = 1: nSmp
    h = H(:, nsmp_idx);
    h(label(nsmp_idx)) = 1;
    H(:, nsmp_idx) = h';
end
H=H';
end
