%  
%immobile licks
clear
folderPath =   'Z:\Kori\ImmobileTaskExperiment\ANMC127\A127-20220809\'
% 
% %control session 
% % %%Load txt file for a session, convert to string 
% 
cd  'Z:\Kori\ImmobileTaskExperiment\ANMC127\A127-20220809\A127-20220809-06'

    text1 = fileread('A127-20220809-06T.txt');
    string(text1);
    strtext1 = string(text1);
    strtext1 = split(strtext1);
    
% % % %% Extract LE statemeLEs and separate into rows
 LEtxt = ("$LE,");
 LEs1 = contains(strtext1,LEtxt);
 LESession1 = strtext1(LEs1);

 
% % %  %split the 1 row $LE iLEo 4 columns
 for i=1:size(LESession1, 1);
    LEtrial1 = LESession1(i,:);
     LEtrials1 =  strsplit(LEtrial1, ',');
    LEoutput1(i,:) = LEtrials1; 
    LEsplit1 = LEoutput1;
 end
% %  

% % % get just lick column and covert to num
 Licktr1 = LEsplit1(:,4);
 
 for i=1:size(Licktr1, 1);
     LickTrl1 = Licktr1(i,:);
     LickTrls1 = str2num(LickTrl1);
     Lick1(i,:) = LickTrls1;
     Licked1 = Lick1;
 end
 
 
 Licks1 = (Licked1(:) == 1);
  L = (1);
 Ls1 = ismember(Licked1,L);
 LickTime1 = Licked1(Ls1);
 

 
% % % % get just time column and covert to num
 TimeL1 = LEsplit1(:,2);
 
 for i=1:size(TimeL1, 1);
     TimeLi1 = TimeL1(i,:);
    TimeLic1 = str2num(TimeLi1);
     TimeLick1(i,:) = TimeLic1;
     TimeLicks1 = TimeLick1;
 end
 
 TimeLickks1 = TimeLicks1(1:2:end);
%      
% % %% Extract NT statements and separate into rows
 NTtxt = ("$NT,");
 NTs1 = contains(strtext1,NTtxt);
 NTSession1 = strtext1(NTs1);

 
% %  %split the 1 row $NT into 4 columns
 for i=1:size(NTSession1, 1);
    NTtrial1 = NTSession1(i,:);
     NTtrials1 =  strsplit(NTtrial1, ',');
    NToutput1(i,:) = NTtrials1; 
    NTsplit1 = NToutput1;
 end
%  
% % get just trial # column and covert to num
 trials1 = NTsplit1(:,4);
 
 for i=1:size(trials1, 1);
     trialn1 = trials1(i,:);
     trialns1 = str2num(trialn1);
    trialnum1(i,:) = trialns1;
 end
 
  TrTime1 = NTsplit1(:,2);
 
 for i=1:size(TrTime1, 1);
     TrTimes1 = TrTime1(i,:);
    TrTimesa1 = str2num(TrTimes1);
     TrTimeAbs1(i,:) = TrTimesa1;
 end
 
 % % %% Extract NT statements and separate into rows
 PEtxt = ("$PE,");
 PEs1 = contains(strtext1,PEtxt);
 PESession1 = strtext1(PEs1);

 % %  %split the 1 row $PE into 4 columns
 for i=1:size(PESession1, 1);
    PEtrial1 = PESession1(i,:);
     PEtrials1 =  strsplit(PEtrial1, ',');
    PEoutput1(i,:) = PEtrials1; 
    PEsplit1 = PEoutput1;
 end
 
   RewTime1 = PEsplit1(:,2);
 
  for i=1:size(RewTime1, 1);
     RewTimes1 = RewTime1(i,:);
    RewTimesa1 = str2num( RewTimes1);
     RewardTimeAbs1(i,:) = RewTimesa1;
 end

  RewardTime1 =  RewardTimeAbs1(1:2:end);

 delay = 4000;
 startcue = 1000;
 
 rewardDelTime = {};
 for i= 1:size(trialnum1,1) -1;
 rewDelTime1 =  RewardTime1(find(RewardTime1 > TrTimeAbs1(i) &   RewardTime1 < TrTimeAbs1(i+1))) - TrTimeAbs1(i);
 rewardDelTime{end+1}= rewDelTime1;
 end
 
 
 for i = 1:size(TrTimeAbs1,1) -1;

 trialLen1 = TrTimeAbs1(i+1) - TrTimeAbs1(i);
 trialLength1(i,:) = trialLen1;
 end

%get the time of first lick in a trial  
  firstLick = {};
 for i = 1:size(trialnum1)-1
 poop = TimeLickks1(find(TimeLickks1 > TrTimeAbs1(i) &  TimeLickks1 < TrTimeAbs1(i+1),1)) - TrTimeAbs1(i);
 firstLick{end+1} = poop;
 end
  avgFirstLickTrial = cellfun(@mean,firstLick);
 ind = ~isnan(avgFirstLickTrial);
 avgFirstLickTrialN= avgFirstLickTrial(ind);
 avgfirstLickN = mean(avgFirstLickTrialN);
 
 
 %get the time of first 3 licks in a trial  
   first3Lick = {};
  for i = 1:size(trialnum1)-1
 poop = TimeLickks1(find(TimeLickks1 > TrTimeAbs1(i) &  TimeLickks1 < TrTimeAbs1(i+1),3)) - TrTimeAbs1(i);
 first3Lick{end+1} = poop;
  end
 
 avg3lick = cellfun(@mean,first3Lick);
 ind = ~isnan(avg3lick);
 avg3LickTrialN= avg3lick(ind);
avg3lickAll= mean(avg3LickTrialN);
 
  %get the time of all licks in a trial  
  AllLick = {};
  for i = 1:size(trialnum1)-1
      poopAll = TimeLickks1(find(TimeLickks1 > TrTimeAbs1(i) &  TimeLickks1 < TrTimeAbs1(i+1))) - TrTimeAbs1(i);
      AllLick{end+1} = poopAll;
  end
 
  
  
  
 avgAllLickTrial = cellfun(@mean,AllLick);
 ind = ~isnan(avgAllLickTrial);
 avgAllLickTrialN= avgAllLickTrial(ind);
 avgAllLickN = mean(avgAllLickTrialN);
 
LickNoNAN = AllLick(~cellfun(@isempty, AllLick));
% cellfun(@plot,LickNoNAN);
 
 fullpath = [cd '_lickavgSC.mat']
 save(fullpath,'avgAllLickN','avgfirstLickN', 'avg3lickAll', 'AllLick', 'first3Lick', 'firstLick', 'LickNoNAN', 'avgFirstLickTrialN');
 