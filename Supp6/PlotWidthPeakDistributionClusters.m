%%Plot comparision results 
load('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\PAC_Kmeans_noPCA_start_2\KmeansResults.mat')

trialtype = 1
if trialtype == 1 
    TrStr = 'AllTr';
elseif trialtype ==2
    TrStr = 'EarlyLickTr'
elseif trialtype == 3
    TrStr = 'LateLickTr'
end
%%TIC vs field width

load(['Z:\Kori\immobile_code\ReviewAnalysis\Width\FieldWidth' TrStr '05std.mat'])
TimeCellWidth = fieldSizeSec;
load(['Z:\Kori\immobile_code\ReviewAnalysis\Width\TICWidth' TrStr '05std.mat'])
TICWidthClu1 = fieldSizeSec(clusters.idx ==1);
TICWidthClu2 = fieldSizeSec(clusters.idx ==2);
[h,P] = kstest2(TimeCellWidth, TICWidthClu1)
[h,P] = kstest2(TimeCellWidth, TICWidthClu2)
[h,P] = kstest2(TICWidthClu1, TICWidthClu2)

sem = std(TimeCellWidth) / sqrt(length(TimeCellWidth));
TimeCellData = [mean(TimeCellWidth), sem]

sem = std(TICWidthClu1) / sqrt(length(TICWidthClu1));
Clu1Data = [mean(TICWidthClu1), sem]

sem = std(TICWidthClu2) / sqrt(length(TICWidthClu2));
Clu2Data = [mean(TICWidthClu2), sem]

figure
hold on
histogram(TICWidthClu1, 'BinWidth', 0.5, 'Normalization', 'probability', 'FaceColor','g')
histogram(TICWidthClu2, 'BinWidth', 0.5, 'Normalization', 'probability', 'FaceColor', 'b')
histogram(TimeCellWidth, 'BinWidth', 0.5, 'Normalization', 'probability', 'FaceColor', [0.5 0 0.5])
legend('Ramp down', 'Ramp up', 'TimeCells')
xlabel('Time (s)')
ylabel('Probability')
title(['Width-' TrStr])
ylim([0 0.35])
set(gca, 'FontSize', 14)
T = ['TICvsTimeCellWidth_Clu2std' TrStr];
       savefig([T '.fig'])
    print('-painters','-dpdf',[T],'-r600');
    print('-painters','-dpng',[T],'-r600');


%%TIC vs Field peaks
load(['Z:\Kori\immobile_code\ReviewAnalysis\Width\FieldPeak' TrStr '.mat'])
TimeCellPeak = Peaks/500;
load(['Z:\Kori\immobile_code\ReviewAnalysis\Width\TICPeak' TrStr '.mat'])
TICPeak = Peaks/500;
TICPeakClu1 = TICPeak(clusters.idx ==1);
TICPeakClu2 = TICPeak(clusters.idx ==2);

sem = std(TimeCellPeak) / sqrt(length(TimeCellPeak));
TimeCellData = [mean(TimeCellPeak), sem]

sem = std(TICPeakClu1) / sqrt(length(TICPeakClu1));
Clu1Data = [mean(TICPeakClu1), sem]

sem = std(TICPeakClu2) / sqrt(length(TICPeakClu2));
Clu2Data = [mean(TICPeakClu2), sem]


[h,P] = kstest2(TimeCellPeak, TICPeakClu1)
[h,P] = kstest2(TimeCellPeak, TICPeakClu2)
[h,P] = kstest2(TICPeakClu1, TICPeakClu2)

cd('Z:\Kori\immobile_code\ReviewAnalysis\Width\')
figure
hold on
histogram(TICPeakClu1, 'BinWidth', 0.5, 'Normalization', 'probability','FaceColor','g')
histogram(TICPeakClu2, 'BinWidth', 0.5, 'Normalization', 'probability', 'FaceColor', 'b')
histogram(TimeCellPeak, 'BinWidth', 0.5, 'Normalization', 'probability', 'FaceColor', [0.5 0 0.5])
legend('Ramp down', 'Ramp up', 'TimeCells')
xlabel('Time (s)')
ylabel('Probability')
title(['PeakTime-' TrStr])
ylim([0 0.35])
set(gca, 'FontSize', 14)
T = ['TICvsTimeCellPeakClu' TrStr];
       savefig([T '.fig'])
    print('-painters','-dpdf',[T],'-r600');
    print('-painters','-dpng',[T],'-r600');

FlipTimeCellInd = TimeCellPeak > 4;

cd('Z:\Kori\immobile_code\ReviewAnalysis\Tau\')
load('Z:\Kori\immobile_code\ReviewAnalysis\Tau\TIC_Tau.mat')
load('Z:\Kori\immobile_code\ReviewAnalysis\Tau\FieldTau.mat')
FieldTau = tau_est(FlipTimeCellInd == 0);
load('Z:\Kori\immobile_code\ReviewAnalysis\Tau\FieldTauFlip-2-6.mat')
FieldTauFlip = tau_est(FlipTimeCellInd == 1);

TimeCellTau = [FieldTau; FieldTauFlip];
Cluster2Tau = bothClusters(1:sum(clusters.idx ==2));
Cluster1Tau = bothClusters(sum(clusters.idx ==2)+1:end);

sem = std(TimeCellTau) / sqrt(length(TimeCellTau));
TimeCellData = [mean(TimeCellTau), sem];

sem = std(Cluster1Tau) / sqrt(length(Cluster1Tau));
Clu1Data = [mean(Cluster1Tau), sem];

sem = std(Cluster2Tau) / sqrt(length(Cluster2Tau));
Clu2Data = [mean(Cluster2Tau), sem];


[h,P] = kstest2(Cluster1Tau, TimeCellTau) %%time cell clu 1

[h,P] = kstest2(Cluster2Tau, TimeCellTau)
[h,P] = kstest2(Cluster2Tau, Cluster1Tau)

figure
hold on
histogram(Cluster1Tau, 'BinWidth', 0.5, 'Normalization', 'probability', 'FaceColor','g')
histogram(Cluster2Tau, 'BinWidth', 0.5, 'Normalization', 'probability', 'FaceColor','b')
histogram(TimeCellTau, 'BinWidth', 0.5, 'Normalization', 'probability', 'FaceColor', [0.5 0 0.5])
legend('Ramp down', 'Ramp up', 'TimeCells')
xlabel('Time (s)')
ylabel('Probability')
title('Tau')
ylim([0 0.35])
set(gca, 'FontSize', 14)
T = ['TICvsTimeCellTauCluster' '-2-6' 'FlipLatePeak'];
       savefig([T '.fig'])
    print('-painters','-dpdf',[T],'-r600');
    print('-painters','-dpng',[T],'-r600');
