
load('Z:\Kori\immobile_code\ReviewAnalysis\ClusterPlots\Block\ClustersArray.mat')
 
 


 
   figure('Units', 'pixels', 'Position', [100, 100, 300, 400])
     subplot(2,1,1)
     
 hold on
      avg_data = mean(Clu2_3sSort);
  x = 1:size(avg_data,2);
 std_data = std(Clu2_3sSort, 0,1,'omitnan')
 std_data = std_data/ sqrt(5);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0.2 0.2 0.2], 'FaceAlpha',0.5)
plot(x, avg_data, 'k', 'LineWidth', 4)

  avg_data = mean(Clu2_5sSort3s);
  x = 1:size(avg_data,2);
 std_data = std(Clu2_5sSort3s, 0,1,'omitnan');
std_data = std_data/ sqrt(5);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0 0.4470 0.7410], 'FaceAlpha',0.3)
 plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 4)
 
 % legend({'','3s delay', '', '5s delay',}, 'Location', 'best')

   xticks([0:500:5000])
 xticklabels({'-3', '-2', '-1', '0', '1', '2', '3', '4', '5', '6', '7'})    
     xlim([500 5000])
 xlabel('Time (s)')
 ylabel('Norm. dFF')
 
  ylim([0 1])
  set(gca, 'FontSize', 10)

 subplot(2,1,2)
 load('Z:\Kori\immobile_code\ReviewAnalysis\ClusterPlots\Block\Timewarpclusters.mat')
 hold on
  title('Time warped')
   avg_data = mean(Clu2_3sSort);
  x = 1:size(avg_data,2);
 std_data = std(Clu2_3sSort, 0,1,'omitnan')
 std_data = std_data/ sqrt(5);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0.2 0.2 0.2], 'FaceAlpha',0.5)
plot(x, avg_data, 'k', 'LineWidth', 4)

  avg_data = mean(Clu2_5sSort3s);;
  x = 1:size(avg_data,2);
 std_data = std(Clu2_5sSort3s, 0,1,'omitnan')
std_data = std_data/ sqrt(5);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)], [0 0.4470 0.7410], 'FaceAlpha',0.3)
 plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 4)
 
  % xlim([ find(timeStepRun == -2)  find(timeStepRun == 7)])
 xlim([500 5000])
xticks([1000 4000])
 xticklabels({'Start' 'First Lick'})
 
 xlabel('Norm. time')
  ylabel('Norm. dFF')
 ylim([0 1])
  set(gca, 'FontSize', 10)
 T = ['BlockCurves2plots' 'Cluster2']
   

  savefig([T '.fig'])
   print('-painters','-dpdf', [T '.pdf'], '-r600')
  print('-painters','-dpng', [T '.png'], '-r600')
 