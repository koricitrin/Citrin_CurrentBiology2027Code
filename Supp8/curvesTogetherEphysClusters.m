% % plot ephys curves together clusters

 load('Z:\Kori\immobile_code\Ephys\Oct2026\FRprofileTable_alignLastLickTIC_Pyr.mat')

load('Z:\Kori\immobile_code\Ephys\Oct2026\PAC_Kmeans_noPCA_start_2\KmeansResults.mat')
timeStepRun = timeStepRun/1250;

for c = 1:2
  
  figure   
 hold on
    avg_data = mean(avgFR_profile_4555(clusters.idx == c,:));
  x = 1:size(avg_data,2);
 std_data = std(avgFR_profile_4555(clusters.idx == c,:), 0,1,'omitnan')
 std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0.2 0.2 0.2], 'FaceAlpha',0.5)
plot(x, avg_data, 'k', 'LineWidth', 4)

  avg_data = mean(avgFR_profile_67(clusters.idx == c,:));;
  x = 1:size(avg_data,2);
 std_data = std(avgFR_profile_67(clusters.idx == c,:), 0,1,'omitnan')
std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0 0.4470 0.7410], 'FaceAlpha',0.3)
 plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 4)
 
 % legend({'','3s delay', '', '5s delay',}, 'Location', 'best')
  
    xlim([find(timeStepRun == -2), find(timeStepRun == 7)]);
   x_tick_pos = [find(timeStepRun == -2), find(timeStepRun == -1), find(timeStepRun == 0), find(timeStepRun == 1),...
                 find(timeStepRun == 2), find(timeStepRun == 3), find(timeStepRun == 4), find(timeStepRun == 5), find(timeStepRun == 6),...
                 find(timeStepRun == 7)];     
   xticks(x_tick_pos);
   xticklabels([-2 -1 0 1 2 3 4 5 6 7]);
 xlabel('Time (s)')
 ylabel('Norm. firing rate')
  ylim([0 0.8])
  set(gca, 'FontSize', 16)
   T = ['EphysCurvesWarp' 'Cluster' num2str(c)]
 savefig([T '.fig'])
   print('-painters','-dpdf', [T '.pdf'], '-r600')
  print('-painters','-dpng', [T '.png'], '-r600')

 figure
 load('Z:\Kori\immobile_code\Ephys\Oct2026\TimeWarpMatrix.mat')
 hold on
  title('Time warped')
    avg_data = mean(PrePost4555(clusters.idx == c,:));
  x = 1:size(avg_data,2);
 std_data = std(PrePost4555(clusters.idx == c,:), 0,1,'omitnan')
 std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0.2 0.2 0.2], 'FaceAlpha',0.5)
plot(x, avg_data, 'k', 'LineWidth', 3)

  avg_data = mean(PrePost67(clusters.idx == c,:));;
  x = 1:size(avg_data,2);
 std_data = std(PrePost67(clusters.idx == c,:), 0,1,'omitnan')
std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0 0.4470 0.7410], 'FaceAlpha',0.3)
 plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 3)
 
  % xlim([ find(timeStepRun == -2)  find(timeStepRun == 7)])
 xticks([800 3601])
 xticklabels({'Start' 'First Lick'})
 xlim([0 3882])
 xlabel('Norm. time')
  ylabel('Norm. firing rate')
 ylim([0 0.8])
  set(gca, 'FontSize', 16)
 T = ['EphysCurvesWarp' 'Cluster' num2str(c)]
   

  savefig([T '.fig'])
   print('-painters','-dpdf', [T '.pdf'], '-r600')
  print('-painters','-dpng', [T '.png'], '-r600')
end


for c = 1:2
   figure('Units', 'pixels', 'Position', [100, 100, 300, 400])
     subplot(2,1,1)
     
 hold on
    avg_data = mean(avgFR_profile_4555(clusters.idx == c,:));
  x = 1:size(avg_data,2);
 std_data = std(avgFR_profile_4555(clusters.idx == c,:), 0,1,'omitnan')
 std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0.2 0.2 0.2], 'FaceAlpha',0.5)
plot(x, avg_data, 'k', 'LineWidth', 4)

  avg_data = mean(avgFR_profile_67(clusters.idx == c,:));;
  x = 1:size(avg_data,2);
 std_data = std(avgFR_profile_67(clusters.idx == c,:), 0,1,'omitnan')
std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0 0.4470 0.7410], 'FaceAlpha',0.3)
 plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 4)
 
 % legend({'','3s delay', '', '5s delay',}, 'Location', 'best')
  
    xlim([find(timeStepRun == -2), find(timeStepRun == 7)]);
   x_tick_pos = [find(timeStepRun == -2), find(timeStepRun == -1), find(timeStepRun == 0), find(timeStepRun == 1),...
                 find(timeStepRun == 2), find(timeStepRun == 3), find(timeStepRun == 4), find(timeStepRun == 5), find(timeStepRun == 6),...
                 find(timeStepRun == 7)];     
   xticks(x_tick_pos);
   xticklabels([-2 -1 0 1 2 3 4 5 6 7]);
 xlabel('Time (s)')
 ylabel('Norm. firing rate')
  ylim([0 0.8])
  set(gca, 'FontSize', 10)

 subplot(2,1,2)
 load('Z:\Kori\immobile_code\Ephys\Oct2026\TimeWarpMatrix.mat')
 hold on
  title('Time warped')
    avg_data = mean(PrePost4555(clusters.idx == c,:));
  x = 1:size(avg_data,2);
 std_data = std(PrePost4555(clusters.idx == c,:), 0,1,'omitnan')
 std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0.2 0.2 0.2], 'FaceAlpha',0.5)
plot(x, avg_data, 'k', 'LineWidth', 3)

  avg_data = mean(PrePost67(clusters.idx == c,:));;
  x = 1:size(avg_data,2);
 std_data = std(PrePost67(clusters.idx == c,:), 0,1,'omitnan')
std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0 0.4470 0.7410], 'FaceAlpha',0.3)
 plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 3)
 
  % xlim([ find(timeStepRun == -2)  find(timeStepRun == 7)])
 xticks([800 3601])
 xticklabels({'Start' 'First Lick'})
 xlim([0 3882])
 xlabel('Norm. time')
  ylabel('Norm. firing rate')
 ylim([0 0.8])
  set(gca, 'FontSize', 10)
 T = ['EphysCurves2plots' 'Cluster' num2str(c)]
   

  savefig([T '.fig'])
   print('-painters','-dpdf', [T '.pdf'], '-r600')
  print('-painters','-dpng', [T '.png'], '-r600')
end
