function NaiveBayesTIC_Train3sTest5s(paths, cond, PAC, train3s, trLength)

if train3s == 1
    TrainStr = 'Train3Test5';
elseif train3s == 2
    TrainStr = 'Train5Test3';
elseif train3s == 3
    TrainStr = 'Train3Test3';
    elseif train3s == 4
    TrainStr = 'Train5Test5';
end
% use a subpopulation of neurons to predit time or  
addpath 'Z:\Kori\immobile_code\Decoder\'
if cond == 1
    CondStr = 'Cue';
elseif cond == 2
    CondStr = 'LastLick';
elseif cond == 3
    CondStr = 'Rew'
elseif Cond == 4
    CondStr = 'Lick'
end

 % sec = 5 for 2s, 6 for 3s, 7 for 4s delay 
% %%%Note: get fileName from path
    for   i = 1:size(paths,1)
    path = paths(i,1:end);
     cd(path)
     sessions = path(1, 43:58)

      filenames = [sessions  '_DataStructure_mazeSection1_TrialType1'];
      
    mazeSess = 1;

    GlobalConst2P_imm;
    
   paramC.minTrNum = 30;
    paramC.timeBin = 0.002; %sec
    std0 = 0.2/paramC.timeBin; %0.2
    paramC.timeBin1 = 0.1; %sec
    timeBinRatio = paramC.timeBin1/paramC.timeBin;
%     std0 = 0.05/paramC.timeBin;
    paramC.gaussFilt = gaussFilter(12*std0, std0);
    lenGaussKernel = length(paramC.gaussFilt);
    normFactor = sum(paramC.gaussFilt);
    paramC.gaussFilt = paramC.gaussFilt./normFactor;
    paramC.numShuffle = 50;
    paramC.minNoNeurons = 20;
  numRec =1;
    naiveBayes = struct( ...
        'trialNo',{cell(1,numRec)},...
        'indNeu',{cell(1,numRec)},...
        'task',zeros(1,numRec),...
        ...
        'filteredSpikeNorm2',{cell(1,numRec)},...
        'time',{cell(1,numRec)},...
        'mdlNorm2',{cell(1,numRec)},...
        'labelN2',{cell(1,numRec)},...
        'PosteriorN2',{cell(1,numRec)},...
        'CostN2',{cell(1,numRec)},...
        'decodingErr',{cell(1,numRec)},...
        'cmNorm2',{cell(1,numRec)},...
        ...
        'labelN2Shuf',{cell(numRec,paramC.numShuffle)},...
        'PosteriorN2Shuf',{cell(numRec,paramC.numShuffle)},...
        'decodingErrShuf',{cell(numRec,paramC.numShuffle)});
    
    naiveBayesMean = struct( ...
        'labelN2',{cell(1,numRec)},...
        'PosteriorN2',{cell(1,numRec)},...
        'CostN2',{cell(1,numRec)},...
        'decodingErr',{cell(1,numRec)},...
        ...
        'labelN2Shuf',{cell(1,numRec)},...
        'PosteriorN2Shuf',{cell(1,numRec)},...
        'decodingErrShuf',{cell(1,numRec)});
    

    
    for r = 1:numRec
        disp(['rec' num2str(r) ' ' filenames(r,:)])
               
        fileNamePeakFR = [filenames(r,:) '_PeakFRAligned' CondStr '_msess1.mat'];
        fullPath = [path fileNamePeakFR];
   
        load(fullPath, 'pFRNonStimStruct', 'trialNoNonStim');
         neuronNo = 1:size(pFRNonStimStruct.peakFR,2);
        indNeu = neuronNo;
        
       % trialNo = length(trialNoNonStim);
    
          fileNameConv = [filenames(r,:) '_align' CondStr '_msess1.mat'];
            fullPath = [path fileNameConv];
            load(fullPath);

            if cond == 1
            CondStr = 'Cue';
            trialsData = trialsCue;
             elseif cond == 2
            CondStr = 'LastLick';
            trialsData = trialsLastLick;
             elseif cond == 3
            CondStr = 'Rew'
            trialsData = trialsRew;
             elseif Cond == 4
            CondStr = 'Lick'
             trialsData = trialsLick;
            end
                    
             fileNameInfo = [filenames(r,:) '_Info.mat'];
             fullPath = [path fileNameInfo];
             load(fullPath);
        
        
             Delay5s = (beh.delayLen/1000000) > 4.9;
             Delay5s = Delay5s(2:end); %remove first tr
             Delay3s = (beh.delayLen/1000000) < 3.1;
             Delay3s = Delay3s(2:end); %remove first tr
        
             AllTr = 1:length(Delay3s);
             trialNoAll = length(AllTr);
             Delay5sTr = AllTr(Delay5s);
             trials5sNo = length(Delay5sTr);
             Delay3sTr = AllTr(Delay3s);
             trials3sNo = length(Delay3sTr);

    if PAC == 1 
     load('OverlapPACs.mat', 'Intersection')
      k = [Intersection];
      neurStr = 'OverlapTIC'
    elseif PAC == 2 
     load("RiseLickDownLLNeurons_thres.mat")
     tj = strcmp(sessions,RiseLickDownLLNeuronID.rec_name(:,1))
     k = [RiseLickDownLLNeuronID.neu_id(tj,:)];
     neurStr = 'LickOn'
    end
      
countSkip = 0;
minusTR = 0;

if trLength == 55
 paramC.trialLenT = 5.5; %sec
 timelength = 2750;  
  LengthStr = 'Bins55s'
elseif trLength == 75
   paramC.trialLenT = 7.5; %sec
 timelength = 3750;  
 LengthStr = 'Bins75s'

elseif trLength == 3
   paramC.trialLenT = 3; %sec
 timelength = 1500;  
 LengthStr = 'Bins3s'

end

for TrType = 1:2
       if TrType == 1
         
  
            nMaxSample = paramC.trialLenT*sampleFq;
            nSamplePerBin = paramC.timeBin*sampleFq;
            if(floor(nSamplePerBin/2) ~= 0)
                paramC.timeStep = floor(nSamplePerBin/2):nSamplePerBin:nMaxSample;
            else
                paramC.timeStep = 1:nSamplePerBin:nMaxSample;
            end
        
            nSamplePerBin = paramC.timeBin1*sampleFq;
            paramC.timeStep1 = floor(nSamplePerBin/2):nSamplePerBin:nMaxSample;
            nBins = length(paramC.timeStep);
                
                          
        for j = 1:size(indNeu,2) %neuron id
              trialsSpikeNeur{j} = [];
              nNeur =  indNeu(j);  
              for  i =2:size(Delay3sTr,2) %tr num %%change to dFF from spikes
                spikesTr =  trialsData.dFFGF{Delay3sTr(i)};
                  if length(spikesTr) < 2750
                    minusTR = countSkip +1;
                    continue
                end
                neurTr = spikesTr(1:timelength,nNeur);
                trialsSpikeNeur{j} = [trialsSpikeNeur{j}; neurTr'];
                clearvars neurTr
              end
        end
       elseif TrType == 2
       
            % paramC.trialLenT = 7.5; %sec
            % timelength = 3750;
             
        for j = 1:size(indNeu,2) %neuron id
              trialsSpikeNeur{j} = [];
              nNeur =  indNeu(j);  
              for  i =2:size(Delay5sTr,2) %tr num %%change to dFF from spikes
                spikesTr =  trialsData.dFFGF{Delay5sTr(i)};
                if length(spikesTr) < 2750
                    minusTR = countSkip +1;
                    continue
                end
                neurTr = spikesTr(1:timelength,nNeur);
                trialsSpikeNeur{j} = [trialsSpikeNeur{j}; neurTr'];
                clearvars neurTr
              end
        end
       end



    for neuID = 1:length(k)
       NeuronID =  k(neuID);
               if TrType == 1
               trialsSpikeNeurNew{neuID} = trialsSpikeNeur{NeuronID};
               goodstr = '3s';
               trialNo3s =  trials3sNo - minusTR - 1;
             
               elseif TrType == 2
             
               trialsSpikeNeurNew{neuID} = trialsSpikeNeur{NeuronID};
               goodstr = '5s';  
          
               trialNo5s = trials5sNo - minusTR - 1;
              
               end
    
    end    


      % collect basic information about the session
      %  naiveBayes.trialNo{r} = trialNoNonStim;
        naiveBayes.indNeu{r} = k;
       neuronNo =  length(k);
        %% calculate filtered spike array for each neuron over  trials
        filteredSpikeArrayRunNorm2 = cell(1,neuronNo);        
        
        for i  = 1:neuronNo
          %  disp(['Neuron ' num2str(indNeu(i))]);   
            %% filter spikes aligned to start run
            spikeArray = trialsSpikeNeurNew{i};
            filteredSpikeArrayRunNorm2{i} = zscore(spikeArray,0,2);      
            % reshape the filtered spike array for training data
            tmp = filteredSpikeArrayRunNorm2{i}';
            tmp1 = reshape(tmp,timeBinRatio,[],size(tmp,2));
            tmp2 = reshape(tmp1,timeBinRatio,[]);
            filteredSpikeNorm2(i,:) = mean(tmp2,1);  %%Edit so you have one vector per cell instead of 50 changed 11/2024     
        end
   
       timeTmp = repmat(paramC.timeStep1'/sampleFq,1,trialNoAll);
       naiveBayes.timeTrain{r} = timeTmp(:);
       gpuTime = naiveBayes.timeTrain{r};
       gpuTime = gpuTime(1:length(filteredSpikeNorm2));

         if TrType == 1
           FSA_3s =  filteredSpikeNorm2;
                 gpuTime3s = gpuTime(1:length(FSA_3s));
        elseif TrType == 2
           FSA_5s =  filteredSpikeNorm2;
                  gpuTime5s = gpuTime(1:length(FSA_5s));
        end
        clear filteredSpikeNorm2

end
           
   

        %% train on all 3s  trials test on 5s trials 
        if length(FSA_3s) < length(FSA_5s)
            TimeBinsMatch = length(FSA_3s)
        else
            TimeBinsMatch = length(FSA_5s)
        end

        gpuTime1 =  gpuTime(1:TimeBinsMatch);
        if train3s == 1
         
         naiveBayes.mdlNorm2{r} = fitcnb(FSA_3s(:,1:TimeBinsMatch)',gpuTime1);
        [naiveBayes.labelN2{r},naiveBayes.PosteriorN2{r},naiveBayes.CostN2{r}] = ...
             predict(naiveBayes.mdlNorm2{r}, FSA_5s(:,1:TimeBinsMatch)');
  
         naiveBayes.decodingErr{r} = naiveBayes.labelN2{r}-gpuTime1;
            trialNo = trialNo5s;
        elseif train3s == 2  %%train 5s test 3s
         naiveBayes.mdlNorm2{r} = fitcnb(FSA_5s(:,1:TimeBinsMatch)',gpuTime1);
        [naiveBayes.labelN2{r},naiveBayes.PosteriorN2{r},naiveBayes.CostN2{r}] = ...
             predict(naiveBayes.mdlNorm2{r}, FSA_3s(:,1:TimeBinsMatch)');
        
         naiveBayes.decodingErr{r} = naiveBayes.labelN2{r}-gpuTime1;
         trialNo = trialNo3s;
        elseif train3s ==3 %train 3 test 3
              kf = 10;
        naiveBayes.mdlNorm2{r} = fitcnb(FSA_3s(:,1:TimeBinsMatch)',gpuTime1,'KFold', kf);
        [naiveBayes.labelN2{r},naiveBayes.PosteriorN2{r},naiveBayes.CostN2{r}] = ...
             kfoldPredict(naiveBayes.mdlNorm2{r});
        naiveBayes.decodingErr{r} = naiveBayes.labelN2{r}-gpuTime1; 

        end
         
        clear   indNeu newneuron filteredSpikeNorm2 filteredSpikeArrayRun filteredSpikeArray spikeArray trialsSpikeNeurNew filteredSpikeTmp
   
%        save_path = ['Z:\Kori\immobile_code\Decoder\fsaNorm\' filenames(r,:) '_filteredSpikeArrayRunNorm2Good.mat'];
%        save(save_path, 'gpuTimeGood', 'timeTmp', 'naiveBayes', 'filteredSpikeNorm2Good', 'filteredSpikeArrayRunNorm2Good',...
%            'paramC', 'timeBinRatio', '-v7.3'); 
        %  save([filenames(r,:) '_cmNorm2dFF.fig']);
       % print('-painters', '-dpng', [filenames(r,:) '_cmNorm2'], '-r600');
      
%       %% calculate mean of classification results
        nBins1 = nBins/timeBinRatio;
        trialNo = TimeBinsMatch/(nBins/50);
        labelN2Tmp = reshape(naiveBayes.labelN2{r},nBins1,trialNo);
        naiveBayesMean.labelN2{r} = mean(labelN2Tmp,2);
        PosteriorN2Tmp = reshape(naiveBayes.PosteriorN2{r},nBins1,trialNo,nBins1);
        naiveBayesMean.PosteriorN2{r} = squeeze(mean(PosteriorN2Tmp,2));
        CostN2Tmp = reshape(naiveBayes.CostN2{r},nBins1,trialNo,nBins1);
        naiveBayesMean.CostN2{r} = squeeze(mean(CostN2Tmp,2));
        decodingErrTmp = reshape(naiveBayes.decodingErr{r},nBins1,trialNo);
        naiveBayesMean.decodingErr{r} = mean(decodingErrTmp,2);
        clear  decodingErrTmp  CostN2Tmp PosteriorN2Tmp labelN2Tmp
        cd(path)
        NB_Path = ['Decoder' neurStr '_' CondStr TrainStr LengthStr]
        NB_Save = [NB_Path '.mat']
        save([NB_Save],'naiveBayes','naiveBayesMean','paramC','-v7.3');
     
        ShuffleLabelWholePopBlock(path, trLength, NB_Path)  
        clearvars -except delay paths CondStr cond good TrType PAC train3s TrainStr trLength
    end
 end