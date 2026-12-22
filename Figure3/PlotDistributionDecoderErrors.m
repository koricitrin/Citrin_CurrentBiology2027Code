function PlotDistributionDecoderErrors(Paths, numIteration, numNeur)

       ErrTIC_Cat =  [];
       ErrFields_Cat =  [];
       ErrRand_Cat =  [];

    for p = 1:size(Paths,1)
        cd(Paths{p})

       ErrTICSess =  [];
       ErrFieldSess =  [];
       ErrRandSess =  [];

        for i = 1:numIteration
            FileRandom = ['NaiveBayesDecoderRandom_LastLick' num2str(numNeur) 'Neurons_' num2str(i) '.mat'];
            load(FileRandom)
            ErrRandSess(i,:) = mean(abs(naiveBayesMean.decodingErr{1}));

             FileField = ['NaiveBayesDecoder_LastLickFieldShuf'  num2str(numNeur) 'Neurons_' num2str(i) '.mat'];
            % FileField = ['NaiveBayesDecoder_LastLickFieldNoTICminMatchNeurons_' num2str(i) '.mat'];
            load(FileField)
            ErrFieldSess(i,:) = mean(abs(naiveBayesMean.decodingErr{1}));

             FileTIC = ['NaiveBayesDecoderTIC_LastLick'  num2str(numNeur) 'Neurons_' num2str(i) '.mat'];
            % FileTIC = ['NaiveBayesDecoderTICnoFieldsLastLickminMatchNeurons_' num2str(i) '.mat'];
            load(FileTIC)
            ErrTICSess(i,:) = mean(abs(naiveBayesMean.decodingErr{1}));

        end

       ErrTIC_Cat =  [ErrTIC_Cat; ErrTICSess];
       ErrFields_Cat =  [ErrFields_Cat; ErrFieldSess];
        ErrRand_Cat =  [ErrRand_Cat; ErrRandSess];

    end

        [h, pRandField] = kstest2(ErrRand_Cat, ErrFields_Cat);
       [h, pRandTIC] = kstest2(ErrRand_Cat, ErrTIC_Cat);
        [h, pFieldTIC] = kstest2(ErrFields_Cat, ErrTIC_Cat);

           meanErrRand =  mean(ErrRand_Cat);
           SEM_Rand =  std(ErrRand_Cat) / sqrt(length(ErrRand_Cat))
           meanErrTIC =  mean(ErrTIC_Cat);
            SEM_TIC =  std(ErrTIC_Cat) / sqrt(length(ErrTIC_Cat))
             meanErrFields =  mean(ErrFields_Cat);
               SEM_Fields =  std(ErrFields_Cat) / sqrt(length(ErrFields_Cat))

        cd('Z:\Kori\immobile_code\ReviewAnalysis\DecoderFieldsTIC\')
        % savename = ['PvaluesDistribution_Neurons' num2str(numNeur) '_Iterations' num2str(numIteration) '.mat'];
        % save(savename, 'pRandField', 'pRandTIC', 'pFieldTIC', 'meanErrFields', 'meanErrTIC', 'meanErrRand')
 
  
           f = figure;
        f.Position = [350 350 380 400];
        hold on 
        
         C = parula(10);

    X = [ {ones(1500,1)}  {ones(1500,1)*2}];
    Y = [{ErrTIC_Cat} {ErrFields_Cat}];
        for Stages = 1:2
        b = boxchart(X{Stages}, Y{Stages})
        
        if Stages == 1
        b.BoxFaceColor = C(1,:); 
        % elseif  Stages == 2
        % b.BoxFaceColor = C(3,:); 
        elseif  Stages == 2
        b.BoxFaceColor = C(4,:); 
        end
 
        title(T)
        xticks(1:1:3)
        % xticklabels({'Early', 'Middle', 'Late'})
        xticklabels({'Early', 'Late'})
        ylabel('Index')
        set(gca, 'FontSize', 16)
         ylim([0.0 0.9])
       
         
                P_TEMP = p_EL;
                xl = 1.35;
                yl = 0.75;    
         
            if P_TEMP  < 0.001
               ptext = ['***'];
            elseif P_TEMP < 0.01
               ptext = ['**'];
            elseif P_TEMP < 0.05
               ptext = ['*'];
            elseif P_TEMP > 0.05
               ptext = ['ns'];
            end   
            text(xl, yl, ptext, 'FontSize',18) 
            xpts = [xl-0.25 xl+0.4]
            ypts = [yl yl];
            f = line(xpts, ypts-0.02, 'LineWidth', 1, 'Color', 'k');
        end
        
        
    figure
    hold on 
     % histogram(ErrRand_Cat, 'BinWidth', 0.05,  'FaceColor', 'k', 'Normalization', 'probability', 'FaceAlpha', 0.5)
      histogram(ErrFields_Cat, 'BinWidth', 0.05, 'FaceColor',  'r', 'Normalization', 'probability','FaceAlpha', 0.5)
    histogram(ErrTIC_Cat, 'BinWidth', 0.05, 'FaceColor',  'b', 'Normalization', 'probability','FaceAlpha', 0.5)
      xlabel('Mean decoder error (s)')
      ylabel('Probability')
      % legend('Random', 'Fields', 'TIC')
      legend( 'Fields', 'TIC')
      set(gca,'FontSize', 20)


   % nameSave1 = ['DecoderErrDistribution_Neurons' num2str(numNeur) '_Iterations' num2str(numIteration)]
   nameSave1 = ['DecoderErrDistribution_NeuronsMatchNoOverlap_Iterations' num2str(numIteration)]
    savefig([nameSave1 '.fig'])
    print('-painters','-dpng',[nameSave1],'-r600');    
     print('-painters','-dpdf',[nameSave1],'-r600'); 
       
     

end