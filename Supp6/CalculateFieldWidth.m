%% code to extract width from neurons'

function CalculateFieldWidth(NeuronType, trtype)
 
    if NeuronType == 1
        load('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\Fields\FR_Profile\FRprofileTable_alignLastLickdffgf.mat')
    NeurStr = 'Field';
    elseif NeuronType ==2
        load('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\FR_Prof\PAC\FRprofileTable_alignLastLickdffgfthres.mat')
    NeurStr = 'TIC';
    end
    
        
    
    if trtype ==1
        AvgDFFArray = avgFR_profile;
        savestr = 'AllTr';
    elseif trtype ==2
         AvgDFFArray = avgFR_profile_3545;
         savestr = 'EarlyLickTr';
    elseif trtype == 3
         AvgDFFArray = avgFR_profile_56;
         savestr = 'LateLickTr';
    end
    
    
          binSize = 0.002;
        odorOnsetBin = 1;
        delayOffsetBin = 3500;
       % Step 6: Estimate field size
        % Filter the mean trace using lowpass filter <1Hz
        fs = 1 / binSize; % Sampling frequency
        lowpassCutoff = 1; % Hz
        
        for neur = 1:size(AvgDFFArray,1)
        meanRate = AvgDFFArray(neur,1500:end);
        [maxVal, maxBin] = max(meanRate);
    
    
        filteredRate = lowpass(meanRate, lowpassCutoff, fs); 
        
        % Use preferred trials (could mean those with highest firing)
        % Here, we assume meanRate is the relevant signal
        
        % Compute baseline using mode
        baseline = mode(filteredRate(odorOnsetBin:delayOffsetBin));
        
        % Threshold = baseline + 0.5 * std
        rateSegment = filteredRate(odorOnsetBin:delayOffsetBin);
        thresholdVal = baseline + 0.5 * std(rateSegment);
        
        % Find left and right boundaries around peak
        left = maxBin;
        while left > odorOnsetBin && filteredRate(left) > thresholdVal
            left = left - 1;
        end
        if left == maxBin, left = odorOnsetBin; end
        
        right = maxBin;
        while right < delayOffsetBin && filteredRate(right) > thresholdVal
            right = right + 1;
        end
        if right == maxBin, right = delayOffsetBin; end
        
        % Field size
        fieldSizeBins = right - left + 1;
        fieldSizeSec(neur) = fieldSizeBins * binSize;
       Peaks(neur) = maxBin;
    
        % figure
        % plot(filteredRate)
        % hold on
        % yline(thresholdVal)
        % xline(maxBin)
        % title(['Width' num2str( fieldSizeSec(neur))])
        % 'stop'
    
    
        end
        cd('Z:\Kori\immobile_code\ReviewAnalysis\Width\')
        savename = [ NeurStr 'Width' savestr '2std' '.mat']
        save(savename, 'fieldSizeSec')
        %      savename = [ NeurStr 'Peak' savestr '.mat']
        % save(savename, 'Peaks')

end
