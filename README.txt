Here, I will put information about the MATLAB Code functions.

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   1- Generating all Combinations %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Main: Testing_all_periods.m (This program generate all the possible combinations 2^29, save all their information on 2^10=1024 .CSV, each nof these files has (2^29)/2^10 entries)

Use: boolean_eq.m (It has all the equations programmed)

%%%%%%%%%%%%%%%%Here I will put information about the MATLAB Code functions

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   1- Generating all Combinations %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Main: Testing_all_periods.m (This program generate all the possible combinations 2^29, save all their information on 2^10=1024 .CSV, each file has (2^29)/2^10 entries)

Use: boolean_eq.m (It has all the equations programmed)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   2- Find attractors             %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Main: Find_attractors.m (This program uses 1024 . CSV files generated in the previous program to find all the 444 attractors and save all the information in a variable called Attractor. mat)

Use: 


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%   3- Classification_attractors   %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Main: Classification_attractors.m (This program identifies if a specific gene is present on an attractor and identifies if it remains on all the time, partially, or is off all the time)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%     Other programs              %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Boolean_equations_2020.m (it reproduces the table given on the paper we are using to get the equations and details on the drive)
There are other programs that I need help finding where I used them or if they are only for testing specific functionalities. 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%     What to do?                 %%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

1- There are 444 attractors. First, we must create a program to classify those attractors based on the Ven Diagram in the paper. 
2- Once we have classified the attractors, we are going to use some of them (I think Alexandra mentioned the Endothelial) 
3- Identify all the possible combinations that land on those specific groups of Attractor 
