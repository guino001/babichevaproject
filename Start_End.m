function [SP,K]= Start_End(sheet)
K=(2^29)/2^10;
SE=0:K:2^29;
length(SE)
SP=SE(sheet);
end