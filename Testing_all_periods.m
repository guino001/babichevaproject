%Computing the period of all the stages
clear
clc
Experiments=(2^29)/2^10;
SE=0:Experiments:2^29;
SHEETS=length(0:Experiments:2^29);
for sheet=1:(SHEETS-1)
    SP=SE(sheet);
    A_dec=cell(Experiments,1);
    A_bin=cell(Experiments,1);
    for J=1:Experiments
        % Number of stage
        N=SP+J-1; % Number of the experiment
        N_bin=zeros(1,29); % Initializing binary representation of N
        Temp=de2bi(N,'left-msb'); % Binary representation of N
        N_bin((30-length(Temp)):end)=Temp;% Initializing binary representation of N
        %% Find periodicity of N
        z=0; % Temporal variable for stop the process once periodicity is found
        M=1; % Varaible to control the while process
        Max=20000; % Max number of iterations
        A_dec{J}(1)=N; % Storage all the patterns
        A_bin{J}(:,1)=N_bin';
        while z==0&&M<(Max+1)
            A_bin{J}(:,M+1)=boolean_eq(A_bin{J}(:,M));
            K=bi2de(A_bin{J}(:,M+1)','left-msb');
            if sum(K==A_dec{J})~=0
                z=1;
                ToFind=length(A_dec{J})-find(K==A_dec{J});
                Period(J)=ToFind+1; % Period of the sequences
                Tail(J)=length(A_dec{J})-Period(J);
            elseif M==Max
                Period(J)=M;
                disp('Max Number of iterations')
                M=M+1;
                A_dec{J}(M)=K;
            else
                M=M+1;
                A_dec{J}(M)=K;
            end
        end
    end
    Table_name=strcat('Data_table_', num2str(sheet),'.csv');
    writetable(table(Period', Tail', A_dec),Table_name)
    % if sheet<=250
    %     page=sheet-0;
    %     writetable(table(Period', Tail', A_dec),'Data_1_250.xlsx','Sheet',page)
    % elseif sheet<=500 && sheet>250
    %     page=sheet-250;
    %     writetable(table(Period', Tail', A_dec),'Data_251_500.xlsx','Sheet',page)
    % elseif sheet<=750 && sheet>500
    %     page=sheet-500;
    %     writetable(table(Period', Tail', A_dec),'Data_501_750.xlsx','Sheet',page)
    % elseif sheet <= 1000 && sheet>750
    %     page=sheet-750;
    %     writetable(table(Period', Tail', A_dec),'Data_751_1000.x.lsx','Sheet',page)
    % else
    %     page=sheet-1000;
    %     writetable(table(Period', Tail', A_dec),'Data_1001_end.xlsx','Sheet',page)
    % end
    clear A_dec A_bin Period Tail
end