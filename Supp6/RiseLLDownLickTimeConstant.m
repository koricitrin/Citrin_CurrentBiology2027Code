function RiseLLDownLickTimeConstant(minrange, maxrange, flip, TICs)
%% identify the peak location for each pyrRise and pyrDown neuron 
 
if TICs == 1
fr_profile_path = ['Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\FR_Prof\PAC\FRprofileTable_alignLastLickdffgfthres.mat'];
namestr = 'TIC';
else
fr_profile_path =   ['Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\Fields\FR_Profile\FRprofileTable_alignLastLickdffgf.mat'];  
namestr = 'Fields';
end
load(fr_profile_path, 'avgFR_profile' , 'neu_id', 'rec_name', 'timeStepRun');
  save_path2 = ['Z:\Kori\immobile_code\ReviewAnalysis\Tau\-2-6\'];

   
   % load('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\FR_Prof\PAC\FR_Prof_3545_56_normTogether.mat')
  % load('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\FR_Prof\FR_Prof_3545_56_normTogether.mat')
   
  if flip == 1
  avgFR_profile =   fliplr(avgFR_profile);
  flipstr = 'flip';
  else
 
       flipstr = '';
  end
    timeStepRun = [-3:0.002:6.998];
   
    GlobalConst2P_imm;
    
%     if(exist([pathAnal1 'avgFRProfile_PeakAndTau.mat']))
%         load([pathAnal1 'avgFRProfile_PeakAndTau.mat']);
%     else
        nBootstraps = 500;
        
 
        %% identify peaks
        % PyrRise
        % time step indices during which the peak will be identified
        idx_TimeAftRun = find(timeStepRun > minrange & timeStepRun <= maxrange); % after run onset
        PyrRisePeak_AftRun.idx_TimeAftRun = idx_TimeAftRun;
 
        PyrRisePeak = peakDetectionPyr(timeStepRun,avgFR_profile,idx_TimeAftRun);
        
    
      %% identify trough 
       
       locPeak = PyrRisePeak.loc;
        PyrRiseTrough = troughDetectionPyr(timeStepRun,avgFR_profile,locPeak);
       
   
      
      cd(save_path2)
        save([namestr '_Peak_' flipstr '_' num2str(minrange) '-' num2str(maxrange) '.mat'], 'PyrRisePeak',  'PyrRiseTrough'); 

end




