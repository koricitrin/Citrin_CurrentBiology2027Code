cd('Z:\Kori\immobile_code\Ephys\0403\')
load('FRprofileTable_alignLastLickPAC.mat')
load('IndexTIC_pyr.mat')

 avgFR_profile = avgFR_profile(logPyrTIC_Cat,:);
 avgFR_profile_56 = avgFR_profile_56(logPyrTIC_Cat,:);
  avgFR_profile_4555 = avgFR_profile_4555(logPyrTIC_Cat,:);
   avgFR_profile_67 = avgFR_profile_67(logPyrTIC_Cat,:);

  save('FRprofileTable_alignLastLickTIC_Pyr.mat', 'avgFR_profile_67', 'avgFR_profile_4555', "avgFR_profile_56", "avgFR_profile", "timeStepRun")

load('RiseLastLickDownLickNeurons.mat')

RatioLL = RiseLLDownLickRatio.RatioLastLick(logPyrTIC_Cat);

save('RatioLL_TIC_pyr.mat', 'RatioLL')