%%plot heatmap based on clusters and ratios
load('Z:\Kori\immobile_code\RiseDown\FR_profiles\RiseLLDownL\D2\valid\FRprofileTable_alignLastLickdffgfthres.mat')

 load('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\D2\valid\PAC_Kmeans_noPCA_start_2\KmeansResults.mat')

  Clu1All = avgFR_profile(clusters.idx == 1,:);

 for n = 1:size(Clu1All,1)
     R(n,:) =   mean(Clu1All(n, 1500:1750))/mean(Clu1All(n, 1250:1500));
 end
     [M,Ind1all] = sort(R); 
    Clu1AllSort = Clu1All(Ind1all,:);

clear Ind M n R

  Clu2All = avgFR_profile(clusters.idx == 2,:);

 for n = 1:size(Clu2All,1)
     R(n,:) =   mean(Clu2All(n, 1500:1750))/mean(Clu2All(n, 1250:1500));
 end
     [M,Ind2all] = sort(R); 
    Clu2AllSort = Clu2All(Ind2all,:);

clear Ind M n R
  MatrixAll = [Clu2AllSort; Clu1AllSort];


cd('Z:\Kori\immobile_code\ReviewAnalysis\ClusterPlots\Fig6Learning\')


figure
    hold on
    imagesc(MatrixAll)
       colormap(flipud(gray))
       yline(size(Clu2All,1),'b', 'LineWidth', 2.5)
     % colormap(jet)
     axis square
     xticks(0:500:5000)
     xticklabels(-3:7)
     ylim([0 size(MatrixAll,1)])
      yticks(0:50:size(MatrixAll,1))
     xlim([500 4000])
     ylabel('Neurons')
     set(gca, 'FontSize', 16)
       xlabel('Time (s)')
    plot(1500*[1 1], ylim, 'm--', 'LineWidth',3); 
     T = ['TIC_Clusters_All_validD2']
       savefig([T '.fig'])
    print('-painters','-dpdf',[T],'-r600');
    print('-painters','-dpng',[T],'-r600');



 