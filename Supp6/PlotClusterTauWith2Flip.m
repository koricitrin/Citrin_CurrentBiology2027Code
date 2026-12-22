
%%estimate tau clusters

cd('Z:\Kori\immobile_code\ReviewAnalysis\Tau\')
load('TIC_PeakAndTau3_-2-6.mat')
 fr_profile_path = ['Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\FR_Prof\FRprofileTable_alignLastLickdffgfthres.mat'];
 load(fr_profile_path, 'avgFR_profile', 'neu_id', 'rec_name');
timeStepRun = [-3:0.002:6.998];

 load('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\PAC_Kmeans_noPCA_start_2\KmeansResults.mat')
% 



for clustersCount = 1:2
    clearvars -except clusters avgFR_profile clustersCount timeStepRun tau_clu1
    if clustersCount == 1 
        load('TIC_PeakAndTau3_-2-6.mat')
          avgFR_profile1 = avgFR_profile(clusters.idx == clustersCount,:);
           avgFR_profileTemp = avgFR_profile1;

    else 
          load('avgFRProfile_Tau_Flip_-3-5.mat')
            avgFR_profile2 = fliplr(avgFR_profile(clusters.idx == clustersCount,:));
            avgFR_profileTemp = avgFR_profile2;
    end
     % avgFR_profileTemp = avgFR_profile(clusters.idx == clustersCount,:);
      locPeak = PyrRisePeak.loc(clusters.idx == clustersCount);
      ampPeak = PyrRisePeak.amp(clusters.idx == clustersCount);
      locTrough = PyrRiseTrough.loc(clusters.idx == clustersCount);
      ampTrough = PyrRiseTrough.amp(clusters.idx == clustersCount);
      tau_est =[];

    for n = 1:size(locPeak,2)

    threshold = ampPeak(n) - 0.632 * (ampPeak(n) - ampTrough(n));
    idx_tau = find(avgFR_profileTemp(n,locPeak(n):locTrough(n)) < threshold, 1, 'first');
    tauloc = idx_tau+locPeak(n);
     if isempty(tauloc)
         continue
     end
    tau_est(n,:) = (timeStepRun(tauloc) - timeStepRun(locPeak(n)));

    end

 if clustersCount == 1
     tau_clu1 = tau_est;
 elseif clustersCount == 2
     tau_clu2 = tau_est;
 end

 clear avgFR_profileTemp




figure
hold on
histogram(tau_est, 'BinWidth', 0.5, 'Normalization', 'probability')
ylabel('Probability')
xlabel('Tau (s)')
xticks(0:1:6)
xlim([0 6])
ylim([0 0.25])
set(gca, 'FontSize', 18)
if clustersCount == 1
T = ['TICs_tau-2-6' 'Cluster' num2str(clustersCount)];
elseif clustersCount == 2
    T = ['TICs_tau-3-5' 'Cluster' num2str(clustersCount) ' flip'];
end
 savefig([T '.fig'])
 print('-painters','-dpdf',[T],'-r600');
 print('-painters','-dpng',[T],'-r600');

% 

end
  bothClusters = [tau_clu2; tau_clu1];
  save('TIC_Tau.mat', 'bothClusters')
  
figure
hold on
histogram(tau_clu1, 'BinWidth', 0.5, 'Normalization', 'probability')
histogram(tau_clu2, 'BinWidth', 0.5, 'Normalization', 'probability')
ylabel('Probability')
legend({'Cluster1', 'Cluster2'})
xlabel('Tau (s)')
xlim([0 6])
xticks(0:1:6)
set(gca, 'FontSize', 18)
T = ['TICs_tau-clu-Flip2'];
 savefig([T '.fig'])
 print('-painters','-dpdf',[T],'-r600');
 print('-painters','-dpng',[T],'-r600');
  % cd(save_path2)
  % save("TauClustersData_-2-6s.mat", 'tau_clu2', "tau_clu1")


MeanTau1 = mean(tau_clu1);
Sem1 = std(tau_clu1)/ sqrt(15);
data1 = [MeanTau1 Sem1]
MeanTau2 = mean(tau_clu2)
Sem2 = std(tau_clu2)/ sqrt(15);
data2 = [MeanTau2 Sem2]

[h,p] = kstest2(tau_clu1,tau_clu2)