
%%estimate tau clusters

function FieldTauCode( flip, TICs, minrange, maxrange)

cd('Z:\Kori\immobile_code\ReviewAnalysis\Tau\0-7\')
if TICs == 0
     namesave = 'Field';

 fr_profile_path =   ['Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\Fields\FR_Profile\FRprofileTable_alignLastLickdffgf.mat'];
 load(fr_profile_path, 'avgFR_profile', 'neu_id', 'rec_name');
    if flip == 1
    load(['Fields_Peak_flip_' num2str(minrange) '-' num2str(maxrange) '.mat'])
    flipstr = 'flip';
    elseif flip == 0
    load(['Fields_Peak__' num2str(minrange) '-' num2str(maxrange) '.mat'])
    flipstr = '';
    end
end

if TICs == 1
    namesave = 'TIC';

 fr_profile_path =   ['Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\FR_Prof\PAC\FRprofileTable_alignLastLickdffgfthres.mat'];
 load(fr_profile_path, 'avgFR_profile', 'neu_id', 'rec_name');
    if flip == 1
    load(['TIC_Peak_flip_' num2str(minrange) '-' num2str(maxrange) '.mat'])
       flipstr = 'flip';
    elseif flip == 0
    load(['TIC_Peak__' num2str(minrange) '-' num2str(maxrange)  '.mat'])
      flipstr = '';
    end
end

timeStepRun = [-3:0.002:6.998];
 
 if flip == 0
      avgFR_profileTemp = avgFR_profile;
 else
      avgFR_profile2 = fliplr(avgFR_profile);
            avgFR_profileTemp = avgFR_profile2;
 end


      locPeak = PyrRisePeak.loc;
      ampPeak = PyrRisePeak.amp;
      locTrough = PyrRiseTrough.loc;
      ampTrough = PyrRiseTrough.amp;
      tau_est =[];
count = 0;
    for n = 1:size(locPeak,2)

    threshold = ampPeak(n) - 0.632 * (ampPeak(n) - ampTrough(n));
    idx_tau = find(avgFR_profileTemp(n,locPeak(n):locTrough(n)) < threshold, 1, 'first');
    tauloc = idx_tau+locPeak(n);
    if isempty(idx_tau)
            count = count +1
            n
        continue
      
    end
   
    tau_est(n,:) = (timeStepRun(tauloc) - timeStepRun(locPeak(n)));

    end
 
 save([namesave flipstr 'Tau-' num2str(minrange) '-' num2str(maxrange) '.mat'], 'tau_est')

end