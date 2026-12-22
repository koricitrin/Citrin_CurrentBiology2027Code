%%COM Calculation

%formula: COMtime = Summation(i)[(time(i)*rate(i))]/  Summation(i)[rate(i)]

function PAC_COM_ephys(path, filename)

    for i = 1:size(path,1)
        path_i = [path(i,:) filename(i,:)];
        cd(path(i,:))

        sess = filename(i,1:16);

            % 
            fsa_path = [path_i '_convSpikesAligned_msess1_BefLastLick0.mat'];
            load(fsa_path);

            filteredSpikeArray = filteredSpikeArrayLastLickOnSet;

        load('FirstLick_LL.mat')

        Trials =  1:length(FirstLick);
        Tr3to4temp =   FirstLick< 4 & FirstLick >3;
        Tr35to45temp =   FirstLick< 4.5 & FirstLick >3.5;
         Tr45to55temp =   FirstLick< 5.5 & FirstLick >4.5;
        Tr4to5temp =   FirstLick< 5 & FirstLick >4;

         Tr5to6temp =   FirstLick< 6 & FirstLick >5;
         Tr6to7temp =   FirstLick< 7 & FirstLick >6;

         Tr3to4 = Trials(Tr3to4temp);
         Tr4to5 = Trials(Tr4to5temp);
        Tr35to45 = Trials(Tr35to45temp);
         Tr45to55 = Trials(Tr45to55temp);
        Tr5to6 = Trials(Tr5to6temp);
         Tr4to5 = Trials(Tr4to5temp);
        Tr6to7 = Trials(Tr6to7temp);

        load('TICnoInt.mat')
        sessInd =strcmp(string(filename(i,1:16)), RiseLLDownLickNeuronID.rec_name);
        TICs = RiseLLDownLickNeuronID.neu_id(sessInd);
   
       foldername = ['TIC_COM_EarlyLate'];   
       mkdir(foldername)  
       savepath = [path(i,:) foldername]
       cd(savepath)
       timeStepRun = timeStepRun/1250;
         Range = ([find(timeStepRun == 0), find(timeStepRun == 8)]);
         time = 1:(Range(2)-Range(1))+1;
       smoothWindow = floor(0.1 * 1250);
        b_filt = ones(1, smoothWindow) / smoothWindow; % Numerator for moving average
        a_filt = 1;
         
            for n = 1:size(TICs,2)
                neuron = TICs(n)
     
              
                 NeuronData67 =  mean(filteredSpikeArray{neuron}(Tr6to7,Range(1):Range(2)));
                  y = filtfilt(b_filt, a_filt, NeuronData67);
                 NeuronData67_Norm = (y- min(y))/(max(y) - min(y));
                com_67(n,:) = sum(time .* NeuronData67_Norm) / sum(NeuronData67_Norm);

           

                NeuronData4555 =  mean(filteredSpikeArray{neuron}(Tr45to55,Range(1):Range(2)));
                 y = filtfilt(b_filt, a_filt, NeuronData4555);
                 NeuronData4555_Norm = (y- min(y))/(max(y) - min(y));
                 com_4555(n,:) = sum(time .* NeuronData4555_Norm) / sum(NeuronData4555_Norm);



              %   figure
              %   hold on 
              %   plot(NeuronDataEarly, 'Color', 'k')
              %   xline(com_3545(n), 'k')
              %  plot(NeuronDataLate, 'Color', 'b')
              %   xline(com_56(n), 'b')
              %   T = ['neuron' num2str(neuron)]
              %   title(T)
              % print('-painters','-dpng',[T],'-r600');
              % 
              %   savefig([T '.fig'])
            end


            save('COM_Norm_0.mat', 'com_4555', 'com_67', 'timeStepRun')
            clearvars -except path filename 
      %   cd(Path
      %  foldername = ['PAC_COM_6s'];   
      %  mkdir(foldername)  
      %  savepath = [Path foldername]
      % cd(savepath)
      %       for n = 1:size(Fields,1)
      %           neuron = Fields(n)
      %           NeuronData =  mean(dFFGFArray{neuron}(:,1501:end-500));
      %           com = sum(time .* NeuronData) / sum(NeuronData);
      %           figure
      %           hold on 
      %           plot(NeuronData)
      %           xline(com, 'r')
      %           T = ['neuron' num2str(neuron)]
      %           title(T)
      %         print('-painters','-dpng',[T],'-r600');
      % 
      %      savefig([T '.fig'])
      %       end
    end
end