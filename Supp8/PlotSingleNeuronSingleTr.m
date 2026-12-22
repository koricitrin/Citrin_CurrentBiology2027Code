

% plot single trial traces for ramps

% load('A083-20221119-06_DataStructure_mazeSection1_TrialType1_convSpikesAligned_msess1_BefLastLick0.mat')
cd('Z:\Raphael_tests\mice_expdata\ANM083\A083-20221119\A083-20221119-06\plots\')
    NeuronSel = [8 11]
        for NeuronNo  = 1:length(NeuronSel)
            NeurTemp = NeuronSel(NeuronNo)
            figure
            plot(mean(filteredSpikeArrayLastLickOnSet{NeurTemp}(:,:)))
             T = ['Neuron' num2str(NeurTemp) '- mean']
                   title(T)
                    xlim([find(timeStepRun == -2000), find(timeStepRun == 9000)]);
                       x_tick_pos = [find(timeStepRun == -2000), find(timeStepRun == -1000), find(timeStepRun == 0), find(timeStepRun == 1000),...
                                     find(timeStepRun == 2000), find(timeStepRun == 3000), find(timeStepRun == 4000), find(timeStepRun == 5000), find(timeStepRun == 6000),...
                                     find(timeStepRun == 7000), find(timeStepRun == 8000), find(timeStepRun == 9000)];     
                       xticks(x_tick_pos);
                       xticklabels([-2 -1 0 1 2 3 4 5 6 7 8 9]);
                       xlabel('Time from last lick (s)')
                    
               savefig([T '.fig'])
               print('-painters','-dpng', [T '.png'], '-r600')
               for tr = 2:100
                   figure
                   plot(filteredSpikeArrayLastLickOnSet{NeurTemp}(tr,:))
                   T = ['Neuron' num2str(NeurTemp) '- tr ' num2str(tr)]
                   title(T)
                    xlim([find(timeStepRun == -2000), find(timeStepRun == 9000)]);
                       x_tick_pos = [find(timeStepRun == -2000), find(timeStepRun == -1000), find(timeStepRun == 0), find(timeStepRun == 1000),...
                                     find(timeStepRun == 2000), find(timeStepRun == 3000), find(timeStepRun == 4000), find(timeStepRun == 5000), find(timeStepRun == 6000),...
                                     find(timeStepRun == 7000), find(timeStepRun == 8000), find(timeStepRun == 9000)];     
                       xticks(x_tick_pos);
                       xticklabels([-2 -1 0 1 2 3 4 5 6 7 8 9]);
                       xlabel('Time (s)')
                     savefig([T '.fig'])
                     print('-painters','-dpng', [T '.png'], '-r600')
               end
        end