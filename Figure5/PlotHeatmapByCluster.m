%%plot heatmap based on clusters and ratios
load('Z:\Kori\immobile_code\BlockDelay\RiseDown\FR_Profiles\OverlapPAC\FRprofileTable_alignLastLickOverlapPacs.mat')

load('Z:\Kori\immobile_code\BlockDelay\RiseDown\FR_Profiles\OverlapPAC\PAC_Kmeans_noPCA_start_2_overlap\KmeansResults3sBlock.mat')
  Clu1_3s = avgFR_profile_3sDelay(clusters.idx == 1,:);

 for n = 1:size(Clu1_3s,1)
     R(n,:) =   mean(Clu1_3s(n, 1500:1750))/mean(Clu1_3s(n, 1250:1500));
 end
     [M,Ind1_3s] = sort(R); 
    Clu1_3sSort = Clu1_3s(Ind1_3s,:);

clear Ind M n R

  Clu2_3s = avgFR_profile_3sDelay(clusters.idx == 2,:);

 for n = 1:size(Clu2_3s,1)
     R(n,:) =   mean(Clu2_3s(n, 1500:1750))/mean(Clu2_3s(n, 1250:1500));
 end
     [M,Ind2_3s] = sort(R); 
    Clu2_3sSort = Clu2_3s(Ind2_3s,:);

clear Ind M n R
   Matrix3s = [Clu1_3s; Clu2_3s];
   % Matrix3s = [Clu1_3sSort; Clu2_3sSort];

 

 Clu1_5s = avgFR_profile_5sDelay(clusters.idx == 1,:);
 
   Clu1_5sSort3s = Clu1_5s(Ind1_3s,:);
 
  Clu2_5s = avgFR_profile_5sDelay(clusters.idx == 2,:);
 
 Clu2_5sSort3s = Clu2_5s(Ind2_3s,:);
  
   

   % Matrix5s = [Clu1_5sSort3s; Clu2_5sSort3s];
    Matrix5s = [Clu1_5s; Clu2_5s];

 

cd('Z:\Kori\immobile_code\ReviewAnalysis\ClusterPlots\Block\')
save('ClustersArray.mat', 'Clu1_3sSort', 'Clu1_5sSort3s', 'Clu2_3sSort', 'Clu2_5sSort3s')
 


figure
    hold on
    imagesc(Matrix3s)
       colormap(flipud(gray))
       yline(size(Clu1_3s,1),'b', 'LineWidth', 2.5)
     % colormap(jet)
     axis square
     xticks(0:500:5000)
     xticklabels(-3:7)
     ylim([0 size(Matrix3s,1)])
      yticks(0:50:size(Matrix3s,1))
     xlim([500 5000])
     ylabel('Neurons')
     set(gca, 'FontSize', 16)
       xlabel('Time (s)')
    plot(1500*[1 1], ylim, 'm--', 'LineWidth',3); 
     T = ['TIC_Clusters_3sBlock_order3']
       savefig([T '.fig'])
    print('-painters','-dpdf',[T],'-r600');
    print('-painters','-dpng',[T],'-r600');


    figure
    hold on
    imagesc(Matrix5s)
       colormap(flipud(gray))
       yline(size(Clu1_3s,1),'b', 'LineWidth', 2.5)
     % colormap(jet)
     axis square
     xticks(0:500:5000)
     xticklabels(-3:7)
     ylim([0 size(Matrix5s,1)])
      yticks(0:50:size(Matrix5s,1))
     xlim([500 5000])
     ylabel('Neurons')
     set(gca, 'FontSize', 16)
       xlabel('Time (s)')
    plot(1500*[1 1], ylim, 'm--', 'LineWidth',3); 
   T = ['TIC_Clusters_5sBlock_order3']
       savefig([T '.fig'])
    print('-painters','-dpdf',[T],'-r600');
    print('-painters','-dpng',[T],'-r600');

  

    %%plot cluster curves
    figure
 hold on
 avg_data = mean(Clu1_3sSort);
  x = 1:size(avg_data,2);
 std_data = std(Clu1_3sSort, 0,1,'omitnan')
 std_data = std_data/ sqrt(5);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0.2 0.2 0.2], 'FaceAlpha',0.5)
plot(x, avg_data, 'k', 'LineWidth', 4)

 avg_data = mean(Clu1_5sSort3s);
  x = 1:size(avg_data,2);
 std_data = std(Clu1_5sSort3s, 0,1,'omitnan')
std_data = std_data/ sqrt(5);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0 0.4470 0.7410], 'FaceAlpha',0.3)
   plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 4)
   legend({'','3s delay', '', '5s delay'}, 'Location', 'best') 
   set(gcf, 'Position', [100 100  550 522]);
 xlim([500 5000])
 xticklabels({'-2', '-1', '0', '1', '2', '3', '4', '5', '6', '7'})
 xlabel('Time (s)')
 ylabel('Norm. dF/F')
  set(gca, 'FontSize', 20)
   ylim([0 1])

  T = ['Cluster1_TIC_curveBlock3'];
  savefig([T '.fig'])
  print('-painters','-dpng', [T '.png'], '-r600')
  print('-painters','-dpdf', [T '.pdf'], '-r600')

    %%plot cluster curves
    figure
 hold on
 avg_data = mean(Clu2_3sSort);
  x = 1:size(avg_data,2);
 std_data = std(Clu2_3sSort, 0,1,'omitnan')
 std_data = std_data/ sqrt(5);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0.2 0.2 0.2], 'FaceAlpha',0.5)
plot(x, avg_data, 'k', 'LineWidth', 4)

 avg_data = mean(Clu2_5sSort3s);
  x = 1:size(avg_data,2);
 std_data = std(Clu2_5sSort3s, 0,1,'omitnan')
std_data = std_data/ sqrt(5);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0 0.4470 0.7410], 'FaceAlpha',0.3)
   plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 4)
  legend({'','3s delay', '', '5s delay'}, 'Location', 'best')
 
   set(gcf, 'Position', [100 100  550 522]);
 xlim([500 5000])
 xticklabels({'-2', '-1', '0', '1', '2', '3', '4', '5', '6', '7'})
 xlabel('Time (s)')
 ylabel('Norm. dF/F')
  set(gca, 'FontSize', 20)
   ylim([0 1])

  T = ['Cluster2_TIC_curve_block'];
  savefig([T '.fig'])
  print('-painters','-dpng', [T '.png'], '-r600')
  print('-painters','-dpdf', [T '.pdf'], '-r600')
