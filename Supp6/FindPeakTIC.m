%%plot TIC peak dist
% load('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\Path4sData\FR_Prof\PAC\FRprofileTable_alignLastLickdffgfthres.mat')

for n = 1:size(avgFR_profile,1)


    [I,M] = max(avgFR_profile(n,1500:end));

    PeakTime(n,:) = (M)/500;
end

save('TIC_Peaks.mat', 'PeakTime')


 [N_Real,edgesReal] = histcounts(PeakTime,14); 

  figure('Position', [50, 50, 500, 350]);
            hold on

            h1= histogram('BinCounts', N_Real, 'BinEdges', edgesReal,'Normalization','probability','DisplayStyle','stairs', 'LineWidth', 3 );
         
 
            xlim([0 7])
            xticks(0:7)
            xticklabels(0:1:7)
            ylim([0 0.6])
                ylim([0 0.6])
            xlabel('Time (s)')
            ylabel('Probability')
            set(gca, 'FontSize', 20)
            T = ['TICPeaks']
            savefig([ T '.fig'])
            print('-painters','-dpng',[ T],'-r600');
             print('-painters','-dpdf',[ T],'-r600');
