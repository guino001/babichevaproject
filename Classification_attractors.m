%%%% Classification of the attractors
clear
clc
load('Attractor.mat','Atractor');
% Adding periods to the attractors
AP1{10}=[];
CTNNB{10}=[];
DLL4{10}=[];
ETS1{10}=[];
FGF2{10}=[];
FLI1{10}=[];
GATA2{10}=[];
HIF1a{10}=[];
LEF1{10}=[];
NFkB {10}=[];
NOTCH{10}=[];
NRARP{10}=[];
NRP1{10}=[];
PDGF_AB{10}=[];
SMAD1{10}=[];
SMAD2{10}=[];
SMAD6{10}=[];
SNAI1{10}=[];
SNAI2{10}=[];
STAT3{10}=[];
TGFB{10}=[];
TGFBR{10}=[];
TWIST1{10}=[];
VEGFA{10}=[];
VEGFR2{10}=[];
WNT5b{10}=[];
WNT7a{10}=[];
ZEB1{10}=[];
ZEB2{10}=[];
for J=1:length(Atractor(:,1))
    %% Binary representation of the attractor
    N_bin=zeros(1,29); % Initializing binary representation of the attractor
    Temp=de2bi(Atractor(J,1),'left-msb'); % Binary representation of the attractor
    N_bin((30-length(Temp)):end)=Temp;% Initializing binary representation of the attractor
    %% Count per each of the genes
    for K=1:Atractor(J,3)
        A_bin(:,K)=N_bin;
        N_bin=boolean_eq(N_bin);
    end
    Sum=sum(A_bin,2);
    for m=1:29
        if m==1
            [AP1] =classf(AP1, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==2
            [CTNNB] =classf(CTNNB, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==3
            [DLL4] =classf(DLL4, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==4
            [ETS1] =classf(ETS1, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==5
            [FGF2] =classf(FGF2, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==6
            [FLI1] =classf(FLI1, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==7
            [GATA2] =classf(GATA2, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==8
            [HIF1a] =classf(HIF1a, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==9
            [LEF1] =classf(LEF1, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==10
            [NFkB] =classf(NFkB, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==11
            [NOTCH] =classf(NOTCH, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==12
            [NRARP] =classf(NRARP, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==13
            [NRP1] =classf(NRP1, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==14
            [PDGF_AB] =classf(PDGF_AB, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==15
            [SMAD1] =classf(SMAD1, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==16
            [SMAD2] =classf(SMAD2, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==17
            [SMAD6] =classf(SMAD6, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==18
            [SNAI1] =classf(SNAI1, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==19
            [SNAI2] =classf(SNAI2, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==20
            [STAT3] =classf(STAT3, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==21
            [TGFB] =classf(TGFB, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==22
            [TGFBR] =classf(TGFBR, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==23
            [TWIST1] =classf(TWIST1, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==24
            [VEGFA] =classf(VEGFA, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==25
            [VEGFR2] =classf(VEGFR2, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==26
            [WNT5b] =classf(WNT5b, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==27
            [WNT7a] =classf(WNT7a, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==28
            [ZEB1] =classf(ZEB1, Atractor(J,1) ,Sum(m), Atractor(J,3));
        elseif m==29
            [ZEB2] =classf(ZEB2, Atractor(J,1) ,Sum(m), Atractor(J,3));
        end
    end
    clear A_bin Sum
end

function [Gene] =classf(Gene, Atr ,Sum_V, period)
if Sum_V==period
    Gene{1}(end+1)=Atr;
    Gene{2}(end+1)=period;
elseif Sum_V==0
    Gene{9}(end+1)=Atr;
    Gene{10}(end+1)=period;
elseif Sum_V==1 && period>1
    Gene{3}(end+1)=Atr;
    Gene{4}(end+1)=period;
elseif Sum_V==2 && period>2
    Gene{5}(end+1)=Atr;
    Gene{6}(end+1)=period;
elseif Sum_V==3 && period>3
    Gene{7}(end+1)=Atr;
    Gene{8}(end+1)=period;
end
end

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
