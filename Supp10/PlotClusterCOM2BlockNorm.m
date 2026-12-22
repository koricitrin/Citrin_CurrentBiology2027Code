%%plot com clusters warp nonwarp 

   load('Z:\Kori\immobile_code\BlockDelay\RiseDown\FR_Profiles\OverlapPAC\PAC_Kmeans_noPCA_start_2_overlap\KmeansResults3sBlock.mat')
for c = 1:2
 load('Z:\Kori\immobile_code\BlockDelay\RiseDown\FR_Profiles\OverlapPAC\COM_Blocks_overlap_norm_0-6.mat')
COM_4555_Cat_Sec =[];
COM_67_Cat_Sec = [];
COM_4555_Cat_Sec = (com_3s(clusters.idx ==c));
COM_67_Cat_Sec = (com_5s(clusters.idx ==c));
[h,p] = kstest2(COM_4555_Cat_Sec, COM_67_Cat_Sec)

 std_data = std(COM_4555_Cat_Sec, 0,1,'omitnan');
 sem_data_4555 = std_data/ sqrt(5);
  data4555 = [mean(COM_4555_Cat_Sec), sem_data_4555]

  std_data = std(COM_67_Cat_Sec, 0,1,'omitnan');
 sem_data_67 = std_data/ sqrt(5);
data67 = [mean(COM_67_Cat_Sec), sem_data_67]

   EffectNonWarpCohen = meanEffectSize(COM_67_Cat_Sec, COM_4555_Cat_Sec, Effect = 'cohen')
    EffectNonWarpMeanDiff = meanEffectSize(COM_67_Cat_Sec,  COM_4555_Cat_Sec)

  cd('Z:\Kori\immobile_code\ReviewAnalysis\ClusterPlots\Block\')
 
  
      figure('Units', 'pixels', 'Position', [100, 100, 400, 400])
     subplot(2,1,1)
    hold on
    histogram(COM_4555_Cat_Sec, 'BinWidth', 50,  'FaceColor', 'k', 'Normalization', 'probability')
    histogram(COM_67_Cat_Sec, 'BinWidth', 50, 'FaceColor',  [0 0.4470 0.7410], 'Normalization', 'probability')
     xlim([0 3000])
      ylim([0 0.25])
    xticks([0:500:3500])

   
    set(gca, 'FontSize', 14)
      xticklabels({0:1:7})
    xlabel('Time (s)')
    ylabel('Probability')
    % legend({'Early lick' 'Late lick'}, 'location', 'northwest')
    title('Center of mass')
        subplot(2,1,2)
        hold on
        load('Z:\Kori\immobile_code\BlockDelay\RiseDown\FR_Profiles\OverlapPAC\PAC_COM_Warp_0-Warp_normTogetherOverlap\COM_Blocks_Norm_Warp_Lick3000.mat')
        com_4555_Cluster = (com_3s(clusters.idx ==c))/3000;
        com_67_Cluster = (com_5s(clusters.idx ==c))/3000;
    histogram(com_4555_Cluster, 'BinWidth',0.015,  'FaceColor', 'k', 'Normalization', 'probability')
    histogram(com_67_Cluster, 'BinWidth', 0.015, 'FaceColor',  [0 0.4470 0.7410], 'Normalization', 'probability')
   
      ylim([0 0.25])
      ylabel('Probability')
    xlim([0 1])
    xticks([0 1])
    xticklabels({'Start' 'First Lick'})
    xlabel('Norm. time')
    set(gca, 'FontSize', 14)
        T = ['TIC-COM 2plotsBlock'  'cluster' num2str(c)]
    print('-painters','-dpdf',[T],'-r600');
    print('-painters','-dpng',[T],'-r600');
    savefig([T '.fig'])

    [h,p] = kstest2(com_4555_Cluster, com_67_Cluster)

 std_data = std(com_4555_Cluster, 0,1,'omitnan');
 sem_data_4555 = std_data/ sqrt(5);
  data4555 = [mean(com_4555_Cluster), sem_data_4555];

  std_data = std(com_67_Cluster, 0,1,'omitnan');
 sem_data_67 = std_data/ sqrt(5);
data67 = [mean(com_67_Cluster), sem_data_67];

   EffectWarpCohen = meanEffectSize(com_67_Cluster, com_4555_Cluster, Effect = 'cohen')
    EffectWarpMeanDiff = meanEffectSize(com_67_Cluster,  com_4555_Cluster)
    
 
end
 