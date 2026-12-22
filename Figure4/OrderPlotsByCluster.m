% %%plot heatmap based on clusters and ratios
% load('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\FR_Prof\FRprofileTable_alignLickdffgfthres.mat')
% avgFR_profile_lick = avgFR_profile;

load('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\FR_Prof\FRprofileTable_alignLickdffgfthres.mat')
 load('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\PAC_Kmeans_noPCA_start_2\KmeansResults.mat')

  Clu1All = avgFR_profile_3545(clusters.idx == 1,:);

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
% 
% clear Ind M n R
%   MatrixAll = [Clu1AllSort; Clu2AllSort];
% 
%  Clu1Lick = avgFR_profile_lick(clusters.idx == 1,:);
%  Clu2Lick = avgFR_profile_lick(clusters.idx == 2,:);
% 
%  MatrixLick = [Clu1Lick(Ind1all,:); Clu2Lick(Ind2all,:)];
% 
% 
% 
% 
% 
% 
 Clu1Late = avgFR_profile_56(clusters.idx == 1,:);

 % for n = 1:size(Clu1Late,1)
 %     R(n,:) =   mean(Clu1Late(n, 1500:1750))/mean(Clu1Late(n, 1250:1500));
 % end
 %     [M,Ind] = sort(R); 
 %    Clu1LateSort = Clu1Late(Ind,:);
      Clu1LateSortAll = Clu1Late(Ind1all,:);
clear Ind M n R

%
 Clu2Late = avgFR_profile_56(clusters.idx == 2,:);

 % for n = 1:size(Clu2Late,1)
 %     R(n,:) =   mean(Clu2Late(n, 1500:1750))/mean(Clu2Late(n, 1250:1500));
 % end
 %     [M,Ind] = sort(R); 
 %    Clu2LateSort = Clu2Late(Ind,:);
   Clu2LateSortAll = Clu2Late(Ind2all,:);
  clear Ind M n R

 % MatrixLate = [Clu1LateSort; Clu2LateSort];
 MatrixLate = [Clu1LateSortAll; Clu2LateSortAll];

 Clu1Early = avgFR_profile_3545(clusters.idx == 1,:);
 Clu2Early = avgFR_profile_3545(clusters.idx == 2,:);


  % for n = 1:size(Clu1Early,1)
  %    R(n,:) =   mean(Clu1Early(n, 1500:1750))/mean(Clu1Early(n, 1250:1500));
  % end
  %   [M,Ind] = sort(R); 
  %   Clu1EarlySort = Clu1Early(Ind,:);
    Clu1EarlySortAll = Clu1Early(Ind1all,:);
% clear Ind M n R
  % for n = 1:size(Clu2Early,1)
  %    R(n,:) =   mean(Clu2Early(n, 1500:1750))/mean(Clu2Early(n, 1250:1500));
  % end
  %    [M,Ind] = sort(R); 
  %   Clu2EarlySort = Clu2Early(Ind,:);
  Clu2EarlySortAll = Clu2Early(Ind2all,:);
 % MatrixEarly = [Clu1EarlySort; Clu2EarlySort];
 MatrixEarly = [Clu1EarlySortAll; Clu2EarlySortAll];
% 
cd('Z:\Kori\immobile_code\ReviewAnalysis\TIC_NoFields\')

% 
%     figure
%     hold on
%     imagesc(MatrixLick)
%        colormap(flipud(gray))
%        yline(size(Clu1Lick,1),'b', 'LineWidth', 2.5)
%      % colormap(jet)
%      axis square
%      xticks(0:500:5000)
%      xticklabels(-3:7)
%      ylim([0 size(MatrixLick,1)])
%       yticks(0:200:size(MatrixLick,1))
%      xlim([500 5000])
%      ylabel('Neurons')
%      set(gca, 'FontSize', 16)
%        xlabel('Time from first lick (s)')
%     plot(1500*[1 1], ylim, 'm--', 'LineWidth',3); 
%      T = ['TIC_Clusters_Lick']
%        savefig([T '.fig'])
%     print('-painters','-dpdf',[T],'-r600');
%     print('-painters','-dpng',[T],'-r600');
% 
% 
% figure
%     hold on
%     imagesc(MatrixAll)
%        colormap(flipud(gray))
%        yline(size(Clu1All,1),'b', 'LineWidth', 2.5)
%      % colormap(jet)
%      axis square
%      xticks(0:500:5000)
%      xticklabels(-3:7)
%      ylim([0 size(MatrixAll,1)])
%       yticks(0:200:size(MatrixAll,1))
%      xlim([500 5000])
%      ylabel('Neurons')
%      set(gca, 'FontSize', 16)
%        xlabel('Time (s)')
%     plot(1500*[1 1], ylim, 'm--', 'LineWidth',3); 
%      T = ['TIC_Clusters_All']
%        savefig([T '.fig'])
%     print('-painters','-dpdf',[T],'-r600');
%     print('-painters','-dpng',[T],'-r600');
% 
% 
    figure
    hold on
    imagesc(MatrixEarly)
       colormap(flipud(gray))
       yline(size(Clu1All,1),'b', 'LineWidth', 2.5)
     % colormap(jet)
     axis square
     xticks(0:500:5000)
     xticklabels(-3:7)
     ylim([0 size(MatrixEarly,1)])
      yticks(0:200:size(MatrixEarly,1))
     xlim([500 5000])
     ylabel('Neurons')
     set(gca, 'FontSize', 16)
       xlabel('Time (s)')
    plot(1500*[1 1], ylim, 'm--', 'LineWidth',3); 
     T = ['TIC_Clusters_3545_sortEarly']
       savefig([T '.fig'])
    print('-painters','-dpdf',[T],'-r600');
    print('-painters','-dpng',[T],'-r600');

    figure
    hold on
      axis square
    imagesc(MatrixLate)
      colormap(flipud(gray))
       ylim([0 size(MatrixEarly,1)])
        yline(size(Clu1All,1),'b', 'LineWidth', 2.5)
         yticks(0:200:size(MatrixEarly,1))
      xticks(0:500:5000)
       % axis square
     xticklabels(-3:7)
     xlim([500 5000])
      xlabel('Time (s)')
          plot(1500*[1 1], ylim, 'm--', 'LineWidth', 3); 
    set(gca, 'FontSize', 16)
      T = ['TIC_Clusters_56_sortEarly']
       savefig([T '.fig'])
    print('-painters','-dpdf',[T],'-r600');
    print('-painters','-dpng',[T],'-r600');

    %plot cluster curves
    figure
 hold on
 avg_data = mean(Clu1EarlySortAll);
  x = 1:size(avg_data,2);
 std_data = std(Clu1EarlySortAll, 0,1,'omitnan')
 std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0.2 0.2 0.2], 'FaceAlpha',0.5)
plot(x, avg_data, 'k', 'LineWidth', 4)

 avg_data = mean(Clu1LateSortAll);
  x = 1:size(avg_data,2);
 std_data = std(Clu1LateSortAll, 0,1,'omitnan')
std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0 0.4470 0.7410], 'FaceAlpha',0.3)
   plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 4)
  legend({'','Early-lick', '', 'Late-lick'}, 'Location', 'best')
  % legend({'3 to 4', '4.5 to 5.5s',}, 'Location', 'best')
   set(gcf, 'Position', [100 100  550 522]);
 xlim([500 5000])
 xticklabels({'-2', '-1', '0', '1', '2', '3', '4', '5', '6', '7'})
 xlabel('Time (s)')
 ylabel('Norm. dF/F')
  set(gca, 'FontSize', 20)
   ylim([0 1])

  T = ['Cluster1_TIC_curve'];
  savefig([T '.fig'])
  print('-painters','-dpng', [T '.png'], '-r600')
  print('-painters','-dpdf', [T '.pdf'], '-r600')

    %%plot cluster curves
    figure
 hold on
 avg_data = mean(Clu2EarlySortAll);
  x = 1:size(avg_data,2);
 std_data = std(Clu2EarlySortAll, 0,1,'omitnan')
 std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0.2 0.2 0.2], 'FaceAlpha',0.5)
plot(x, avg_data, 'k', 'LineWidth', 4)

 avg_data = mean(Clu2LateSortAll);
  x = 1:size(avg_data,2);
 std_data = std(Clu2LateSortAll, 0,1,'omitnan')
std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0 0.4470 0.7410], 'FaceAlpha',0.3)
   plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 4)
  legend({'','Early-lick', '', 'Late-lick'}, 'Location', 'best')
  % legend({'3 to 4', '4.5 to 5.5s',}, 'Location', 'best')
   set(gcf, 'Position', [100 100  550 522]);
 xlim([500 5000])
 xticklabels({'-2', '-1', '0', '1', '2', '3', '4', '5', '6', '7'})
 xlabel('Time (s)')
 ylabel('Norm. dF/F')
  set(gca, 'FontSize', 20)
   ylim([0 1])

  T = ['Cluster2_TIC_curve'];
  savefig([T '.fig'])
  print('-painters','-dpng', [T '.png'], '-r600')
  print('-painters','-dpdf', [T '.pdf'], '-r600')

  figure 
  subplot(2,1,1)
  hold on
 avg_data = mean(Clu1EarlySortAll);
  x = 1:size(avg_data,2);
 std_data = std(Clu1EarlySortAll, 0,1,'omitnan')
 std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0.2 0.2 0.2], 'FaceAlpha',0.5)
plot(x, avg_data, 'k', 'LineWidth', 4)
 avg_data = mean(Clu1LateSortAll);
  x = 1:size(avg_data,2);
 std_data = std(Clu1LateSortAll, 0,1,'omitnan')
std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0 0.4470 0.7410], 'FaceAlpha',0.3)
   plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 4)
  legend({'','Early-lick', '', 'Late-lick'}, 'Location', 'best')
   % set(gcf, 'Position', [100 100  550 522]);
   % axis square
 xlim([500 5000])
  xticks([500:500:5000])
 xticklabels({'-2', '-1', '0', '1', '2', '3', '4', '5', '6', '7'})
  ylabel('Norm. dF/F')
  set(gca, 'FontSize', 20)
   ylim([0 1])

  subplot(2,1,2)
 hold on 
 avg_data = mean(Clu2EarlySortAll);
  x = 1:size(avg_data,2);
 std_data = std(Clu2EarlySortAll, 0,1,'omitnan')
 std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0.2 0.2 0.2], 'FaceAlpha',0.5)
plot(x, avg_data, 'k', 'LineWidth', 4)

 avg_data = mean(Clu2LateSortAll);
  x = 1:size(avg_data,2);
 std_data = std(Clu2LateSortAll, 0,1,'omitnan')
std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0 0.4470 0.7410], 'FaceAlpha',0.3)
   plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 4)
  
% axis square
   % set(gcf, 'Position', [100 100  550 522]);
 xlim([500 5000])
 xticks([500:500:5000])
 xticklabels({'-2', '-1', '0', '1', '2', '3', '4', '5', '6', '7'})
 xlabel('Time (s)')
 ylabel('Norm. dF/F')
  set(gca, 'FontSize', 20)
   ylim([0 1])
  T = ['Cluster1and2_TIC_curveSubplot'];
  savefig([T '.fig'])
  print('-painters','-dpng', [T '.png'], '-r600')
  print('-painters','-dpdf', [T '.pdf'], '-r600')