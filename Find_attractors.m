clear
clc
k=1;

%%%%%%%%%%%%%%%%%%%%%
% First Table
Table_name=strcat('Data_table_1.csv');
T = table2array(readtable(Table_name));
[rows,~]=size(T);
while rows>=1
    tail=T(1,2);
    period=T(1,1);
    Value=min(T(1,(tail+3):(tail+2+period)));
    [Index,~]=find(T(:,3:end)==Value);
    Atractor(k,:)=[Value,length(Index),period];
    T(Index,:)=[];
    [rows,~]=size(T);
    k=k+1;
end
Atractor=sortrows(Atractor,1);
%%%%%%%%%%%%%%%%%%%% Rest of table
 
for sheet=2:1024
    Table_name=strcat('Data_table_', num2str(sheet),'.csv');
    T = table2array(readtable(Table_name));
    [rows,~]=size(T);
    while rows>=1
        tail=T(1,2);
        period=T(1,1);
        Value=min(T(1,(tail+3):(tail+2+period)));
        [Index,~]=find(T(:,3:end)==Value);
        Newindex=find(Atractor(:,1)==Value);
        if Newindex~=0
            Atractor(Newindex,2)=Atractor(Newindex,2)+length(Index);
            T(Index,:)=[];
            [rows,~]=size(T);
        else
            Atractor(k,:)=[Value,length(Index),period];
            T(Index,:)=[];
            [rows,~]=size(T);
            Atractor=sortrows(Atractor,1);
            k=k+1;
        end
    end
end

