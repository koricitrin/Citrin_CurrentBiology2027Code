%plot heatmap ephys sort cluster 
function plotheatmapSortClusterEphys(TablePath,KmeansPath)
    cd(TablePath)
     load('FRprofileTable_alignLastLickPAC.mat')
     load('RiseLastLickDownLickNeurons.mat')

     cd(KmeansPath)
     load('KmeansResults.mat')
    [~,sorted_All_ind]  = sort(RiseLLDownLickRatio.RatioLastLick, 'ascend'); 
    data = [clusters.idx, avgFR_profile];
 
     savestr = 'all';
   


    SortedData = data(sorted_All_ind,:);
    Cluster1_ind = SortedData(:,1) == 1;
    Cluster2_ind = SortedData(:,1) == 2;
    SortedCluster1 = SortedData(Cluster1_ind, 2:end);
    SortedCluster2 = SortedData(Cluster2_ind, 2:end);
    SortedNeurons = [SortedCluster2; SortedCluster1];


    SortedData67 = avgFR_profile_67(sorted_All_ind,:);
    SortedCluster1_67 = SortedData67(Cluster1_ind, :);
    SortedCluster2_67 = SortedData67(Cluster2_ind, :);
    SortedNeurons67 = [SortedCluster1_67; SortedCluster2_67];

        SortedData4555 = avgFR_profile_4555(sorted_All_ind,:);
    SortedCluster1_4555 = SortedData4555(Cluster1_ind, :);
    SortedCluster2_4555 = SortedData4555(Cluster2_ind, :);
    SortedNeurons4555 = [SortedCluster1_4555; SortedCluster2_4555];


    timeStepRun = (timeStepRun/1250)*1000;
   figure
   hold  on
   imagesc((SortedNeurons));
   colormap gray
   cm = colormap;
   colormap(flipud(cm));
   set(gcf, 'Position', [100 100  550 522]);
    xlim([find(timeStepRun == -2000), find(timeStepRun == 7000)]);
   x_tick_pos = [find(timeStepRun == -2000), find(timeStepRun == -1000), find(timeStepRun == 0), find(timeStepRun == 1000),...
                 find(timeStepRun == 2000), find(timeStepRun == 3000), find(timeStepRun == 4000), find(timeStepRun == 5000), find(timeStepRun == 6000),...
                 find(timeStepRun == 7000), find(timeStepRun == 8000), find(timeStepRun == 9000)];     
   xticks(x_tick_pos);
   xticklabels([-2 -1 0 1 2 3 4 5 6 7 8 9]);
   plot(find(timeStepRun == 0)*[1 1], ylim, 'm--', 'LineWidth', 3); 
   yline(size(SortedCluster2,1), 'b', 'LineWidth', 3)
   ax = gca;
   ax.FontSize = 18;
   ylim([0. size(SortedNeurons,1)])
   set(gca, 'ytick', 0:20:size(SortedNeurons,1));
   ylabel('Neurons');
   xlabel('Time (s)');
   save_path1  = ['TICs_sortCluster'];
       cd(TablePath)
   savefig([save_path1 '.fig'])
   print('-painters','-dpng', [save_path1 '.png'], '-r600')
   print('-painters','-dpdf', [save_path1], '-r600')
    %%%%%%%%%%%

      figure
   hold  on
   imagesc((SortedNeurons67));
   colormap gray
   cm = colormap;
   colormap(flipud(cm));
   set(gcf, 'Position', [100 100  550 522]);
    xlim([find(timeStepRun == -2000), find(timeStepRun == 7000)]);
   x_tick_pos = [find(timeStepRun == -2000), find(timeStepRun == -1000), find(timeStepRun == 0), find(timeStepRun == 1000),...
                 find(timeStepRun == 2000), find(timeStepRun == 3000), find(timeStepRun == 4000), find(timeStepRun == 5000), find(timeStepRun == 6000),...
                 find(timeStepRun == 7000), find(timeStepRun == 8000), find(timeStepRun == 9000)];     
   xticks(x_tick_pos);
   xticklabels([-2 -1 0 1 2 3 4 5 6 7 8 9]);
   plot(find(timeStepRun == 0)*[1 1], ylim, 'm--', 'LineWidth', 3); 
   yline(size(SortedCluster1,1), 'b', 'LineWidth', 3)
   ax = gca;
   ax.FontSize = 18;
   ylim([0. size(SortedNeurons,1)])
   set(gca, 'ytick', 0:20:size(SortedNeurons,1));
   ylabel('Neurons');
   xlabel('Time (s)');
   save_path1  = ['TICs_sortCluster_67'];
       cd(TablePath)
   savefig([save_path1 '.fig'])
   print('-painters','-dpng', [save_path1 '.png'], '-r600')
   print('-painters','-dpdf', [save_path1], '-r600')
    %%%%%%%%%%%

        figure
   hold  on
   imagesc((SortedNeurons4555));
   colormap gray
   cm = colormap;
   colormap(flipud(cm));
   set(gcf, 'Position', [100 100  550 522]);
    xlim([find(timeStepRun == -2000), find(timeStepRun == 7000)]);
   x_tick_pos = [find(timeStepRun == -2000), find(timeStepRun == -1000), find(timeStepRun == 0), find(timeStepRun == 1000),...
                 find(timeStepRun == 2000), find(timeStepRun == 3000), find(timeStepRun == 4000), find(timeStepRun == 5000), find(timeStepRun == 6000),...
                 find(timeStepRun == 7000), find(timeStepRun == 8000), find(timeStepRun == 9000)];     
   xticks(x_tick_pos);
   xticklabels([-2 -1 0 1 2 3 4 5 6 7 8 9]);
   plot(find(timeStepRun == 0)*[1 1], ylim, 'm--', 'LineWidth', 3); 
   yline(size(SortedCluster1,1), 'b', 'LineWidth', 3)
   ax = gca;
   ax.FontSize = 18;
   ylim([0. size(SortedNeurons,1)])
   set(gca, 'ytick', 0:20:size(SortedNeurons,1));
   ylabel('Neurons');
   xlabel('Time (s)');
   save_path1  = ['TICs_sortCluster_4555'];
       cd(TablePath)
   savefig([save_path1 '.fig'])
   print('-painters','-dpng', [save_path1 '.png'], '-r600')
   print('-painters','-dpdf', [save_path1], '-r600')

end