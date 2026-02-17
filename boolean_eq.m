%% Input Data
% V is a 29x1 vector that contains the information of the "genes" that are
% active and inactive in the following order
% AP1=V(1)
% CTNNB=V(2)
% DLL4=V(3)
% ETS1=V(4)
% FGF2=V(5)
% FLI1=V(6)
% GATA2=V(7)
% HIF1a=V(8)
% LEF1=V(9)
% NFkB =V(10)
% NOTCH=V(11)
% NRARP=V(12)
% NRP1=V(13)
% PDGF_AB=V(14)
% SMAD1=V(15)
% SMAD2=V(16)
% SMAD6=V(17)
% SNAI1=V(18)
% SNAI2=V(19)
% STAT3=V(20)
% TGFB=V(21)
% TGFBR=V(22)
% TWIST1=V(23)
% VEGFA=V(24)
% VEGFR2=V(25)
% WNT5b=V(26)
% WNT7a=V(27)
% ZEB1=V(28)
% ZEB2=V(29)
%% Output data
% V1 is a 29x1 vector that contains the information of the "genes" that are
% active and inactive using the same order of V, after the discrete time
% unit t given in the model of Weinstein et al.
%% Function
function [V1] = boolean_eq(V)
V1(1)=V(26)||V(16);
V1(2)=V(26)||V(27);
V1(3)=V(3);
V1(4)=V(25)||V(5)||V(29)||V(1);
V1(5)=V(5);
V1(6)=V(6)||V(7)||V(8);
V1(7)=V(6)||V(7)||V(25);
V1(8)=V(8);
V1(9)=V(9)||V(12)||V(16)||V(10)||V(2);
V1(10)=V(14);
V1(11)=V(3)&&~V(12);
V1(12)=V(11);
V1(13)=V(24)&&(V(4)||V(7))&&~V(11);
V1(14)=V(14);
V1(15)=V(22)&&~V(17);
V1(16)=V(22)&&~V(17)&&V(13);
V1(17)=V(6)&&V(7)&&(V(11)||V(15));
V1(18)=(V(8)||V(20)||V(2)||V(1)||V(10)...
    ||V(16))&&(V(11)||V(2))&&~V(23)&&~V(18)&&~V(19);
V1(19)=~(V(18)&&V(7))&&(V(16)||V(19)||V(23)||V(9)||V(11));
V1(20)=V(25);
V1(21)=V(21);
V1(22)=V(21)&&~V(5);
V1(23)=V(2)||V(8);
V1(24)=(~V(26)&&~V(22)&&(V(20)||V(8)))||V(24);
V1(25)=V(24)&&~V(18)&&~V(11)&&(V(6)||V(7)||V(4));
V1(26)=V(26);
V1(27)=V(27);
V1(28)=V(19)||V(2)||V(9);
V1(29)=V(8)||V(4)||V(16)||V(1)||V(18);
V1=V1';
end