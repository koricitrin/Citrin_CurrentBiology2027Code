function ProcessingAligned2P_immList2(pathList, delay, INT)
%  cue  --- condition 2
% rew --- condition 1
% last lick --- condition 3
%lick --- condition 4

mazeSess = 1;
 GlobalConst2P_imm;
 
%           
% %       
 nRec = size(pathList,1);
 for j = 1:nRec
     path =  pathList(j,:);
     if INT == 0 
      % fileName = [path(1,43:end-13) '_DataStructure_mazeSection1_TrialType1']
       fileName = [path(1,43:end-1) '_DataStructure_mazeSection1_TrialType1']
       fileName = [path(1,43:end-6) '_DataStructure_mazeSection1_TrialType1']
     elseif INT ==1
      fileName = [path(1,43:end-1) '_DataStructure_mazeSection1_TrialType1']
     end
   
   
      cd(path)

    BasicInfo_smTr2P_immCopy(path,fileName); %%changed 5/24/24
%     %% align the spikes based on different run onset/reward/cue onset
     disp('Align trials based on reward onset')
     alignToReward2P_imm(path, fileName,mazeSess);
     
     disp('Align trials based on cue onset')
     alignToCue2P_imm(path, fileName,mazeSess);
     
    % % disp('Align trials based on cue offset')
    % % alignToCueOff2P_imm(path, fileName,mazeSess);
    % 
     disp('Align trials to first lick')
     alignToLick2P_imm(path, fileName, mazeSess)

   disp('Align trials to last lick')
    alignToLastLick2P_imm(path, fileName, mazeSess);
   IndNeu_dFFGF(path, delay)
% 
%    %%get behavior parameters
%      disp('Get behavior parameters')
%      getBehParameters2P_imm(path,fileName,mazeSess);
% 

   for i = 1:4
       %  % smooth spike trains
        disp('Convolve spike trains with Gaussian kernel (Rew,CueOn,LaskLick,FirstLick)')
        ConvSpikeTrain_Aligned2P_imm(path,fileName,mazeSess,i);
       % 
         disp(['Calculate peak firing rate with Gaussian kernel, only for spikes aligned to running onset'])
         PeakFiringRate_Aligned2P_immEdit(path,fileName,i,mazeSess,0);
       % 
         disp('Calculate mean firing rate') 
          MeanFiringRateAligned2P_immEdit(path,fileName,i,mazeSess,0);

          disp('Calculate mean firing rate dffgf') 
          MeanFiringRateAligned2P_immEdit_dFFGF(path,fileName,i,mazeSess,0);
        disp('Convolve spike trains with Gaussian kernel (Rew,CueOn,LaskLick,FirstLick), including the time before 0')
        ConvSpikeTrain_AlignedBef2P_imm(path,fileName,mazeSess,i);
        % 
         disp(['Calculate peak firing rate with Gaussian kernel, only for spikes aligned' ...
             'to running onset, including the time before 0'])
        PeakFiringRate_AlignedBef2P_imm(path,fileName,i,mazeSess,0);

      end
% %     


   

end  
end


