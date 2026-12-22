function NaiveBayesWithCrossValImmFieldsIterate(paths, delay, cond, FieldsCond, PickNeurNo, numNeur, iteration)
% use a subpopulation of neurons to predit time or distance
addpath 'Z:\Kori\immobile_code\Decoder\'

if PickNeurNo == 1
numStr = [num2str(numNeur) 'Neurons'];
else
    numStr = '';
end

if cond == 1
    CondStr = 'Cue';
elseif cond == 2
    CondStr = 'LastLick';
elseif cond == 3---
    CondStr = 'Rew'
elseif Cond == 4
    CondStr = 'Lick'
end

 % sec = 5 for 2s, 6 for 3s, 7 for 4s delay 
% %%%Note: get fileName from path
    for   i = 1:size(paths,1)

    path = paths{i}(1,:);
     cd(path)
     sess = path(1, 43:58);
    

      filenames = [sess  '_DataStructure_mazeSection1_TrialType1'];

      if delay == 44       
        paramC.trialLenT = 6.5; %sec
        timelength = 3250;
        bins = 65;
      elseif delay == 4
        paramC.trialLenT = 7; %sec
        timelength = 3500;
        bins = 70;  
        
      elseif delay == 22
        paramC.trialLenT = 4.5; %sec
        timelength = 2250;
        bins = 45;
       elseif delay == 33
        paramC.trialLenT = 5.5; %sec
        timelength = 2750;
        bins = 55;  
        
      end    
      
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
        
     numRec = 1   
            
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
             goodtrials = beh.indGoodTrCtrl;
             badtrials = beh.indBadTrCtrl;
             alltrials = beh.indTrCtrl;
             trialNoAll = size(alltrials,2);    
        
            
       for j = 1:size(indNeu,2) %neuron id
              trialsSpikeNeur{j} = [];
              nNeur =  indNeu(j);  
              for  ii = 2:size(trialsData.dFFGF,2) %tr num %%change to dFF from spikes
                  spikesTr =  trialsData.dFFGF{ii};
                neurTr = spikesTr(1:timelength,nNeur);
                trialsSpikeNeur{j} = [trialsSpikeNeur{j}; neurTr'];
                clearvars neurTr
              end
                  
             %  filteredSpikeArrayMat =  cell2mat(filteredSpikeArrayNew(i));     
         
       end
         
       
%% load fields from all the conditions

       %%load fields 
    if FieldsCond == 1
        AllTrFieldPath = [path 'catFieldsAll' sess];
        load(AllTrFieldPath) 
        AllTrFields = catFields;
    
        BadTrFieldPath = [path 'catFieldsBadTr' sess];
        load(BadTrFieldPath) 
        BadTrFields = catFields;
    
        GoodTrFieldPath = [path 'catFieldsGoodTr' sess];
        load(GoodTrFieldPath) 
        GoodTrFields = catFields;
        
        FieldsCat = [AllTrFields, BadTrFields, GoodTrFields];
        k = unique(FieldsCat);
        FieldStr = ['FieldsAllCond']
    elseif FieldsCond == 2
        AllTrFieldPath = [path 'catFieldsAll' sess];
        load(AllTrFieldPath) 
        k = catFields;
        FieldStr = ['FieldsAllTr']
  elseif FieldsCond == 3
        
        FieldShufPath = [path 'FieldDetectionShuffle'];
        cd(FieldShufPath)
        filenamefields = ['FieldIndexShuffle' CondStr '99.mat'];
        load(filenamefields) 
        Fields = FieldID;
        FieldStr = ['FieldShuf']

    end   
        
   
 for repeat = 1:iteration;
     random_indices = randperm(length(Fields), numNeur);
            
            % 2. Extract the values from the vector
            k = Fields(random_indices);
        trialsSpikeNeurNew = [];
        for neuID = 1:numNeur
          NeuronID =  k(neuID);
          temp =  trialsSpikeNeur{NeuronID};
          trialNo =  trialNoAll -1; 
          trialsSpikeNeurNew{neuID} = temp;
          clear temp
           end
    
       naiveBayes.indNeu{r} = k;
       neuronNo =  numNeur;

   

        %% calculate filtered spike array for each neuron over  trials
        filteredSpikeArrayRunNorm2 = cell(1,neuronNo);        
        
        for i  = 1:neuronNo
          %  disp(['Neuron ' num2str(indNeu(i))]);   
            %% filter spikes aligned to start run
%             spikeArray = zeros(length(trialNoNonStim),nBins+2*lenGaussKernel);
            spikeArray = trialsSpikeNeurNew{i};

             filteredSpikeArrayRunNorm2{i} = zscore(spikeArray,0,2);
            
            % reshape the filtered spike array for training data
            tmp = filteredSpikeArrayRunNorm2{i}';
            tmp1 = reshape(tmp,timeBinRatio,[],size(tmp,2));
            tmp2 = reshape(tmp1,timeBinRatio,[]);
              % filteredSpikeNorm2((i-1)*timeBinRatio+1:i*timeBinRatio,:) = tmp2;  
            filteredSpikeNorm2(i,:) = mean(tmp2,1);  %%Edit so you have one vector per cell instead of 50 changed 11/2024
            


        end
        
        timeTmp = repmat(paramC.timeStep1'/sampleFq,1,trialNoAll);
        naiveBayes.timeTrain{r} = timeTmp(:);
       gpuTime = naiveBayes.timeTrain{r};
       % gpuTime= gpuTime(1:end-bins,1);
       gpuTime = gpuTime(1:length(filteredSpikeNorm2));
                
        %% naive bayes classification trian on 80%  tr test on 20%       
        kf = 10;
        naiveBayes.mdlNorm2{r} = fitcnb(filteredSpikeNorm2',gpuTime,'KFold', kf);
        [naiveBayes.labelN2{r},naiveBayes.PosteriorN2{r},naiveBayes.CostN2{r}] = ...
             kfoldPredict(naiveBayes.mdlNorm2{r});
         ('first model done')
        naiveBayes.decodingErr{r} = naiveBayes.labelN2{r}-gpuTime; 

         
        clear   indNeu newneuron filteredSpikeNorm2 filteredSpikeArrayRun filteredSpikeArray spikeArray trialsSpikeNeurNew filteredSpikeTmp
   

%         %% calculate mean of classification results
      nBins1 = nBins/timeBinRatio;
       % trialNo = trialNo + 1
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
    NB_Path = ['NaiveBayesDecoder_' CondStr FieldStr numStr '_' num2str(repeat)];
    NB_Save = [NB_Path '.mat'];
        save([NB_Save],'naiveBayes','naiveBayesMean','paramC','-v7.3');
     ShuffleLabelWholePop(path, delay,NB_Path)  
 end
    clearvars -except delay paths CondStr cond FieldsCond NumCellMatch PickNeurNo numStr numNeur iteration
 
    end
      end