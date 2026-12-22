
function PlotPosteriorWholePopCatSessMax(paths, delay, TrSess, cond, NBPath, savepath)
%PlotPosteriorNaiveBayesKori('Z:\Kori\immobile_2p\anmc132\A132-20221120\A132-20221120-02\', 'A132-20221120-02', 1, 2, 2, 2, 1)
%(DatavsShuf == 1) = data, 2 == shuf

  

datacolor = [0 0.4470 0.7410];
 
  if(cond == 1)
        condStr = 'Cue';
        labelStr = 'cue onset'
    elseif(cond == 2)
        condStr = 'LastLick';
        labelStr = 'last lick'
     end
    
  if(TrSess == 1)
        TrSStr = 'Tr';
     elseif(TrSess == 2)
         TrSStr = 'Sess';
  end

  if (delay == 2)
        bins = 50
    elseif (delay == 22)
        bins = 45  
        elseif (delay == 3)
        bins = 30; 
            naiveBayesMean.time = {0.05:0.1:3};   
      time = naiveBayesMean.time{1} ;  
    elseif (delay == 33)
        bins = 55   
            naiveBayesMean.time = {0.05:0.1:5.5};   
      time = naiveBayesMean.time{1} ;  
    elseif (delay == 4)
        bins = 70
           naiveBayesMean.time = {0.05:0.1:6.95};   
      time = naiveBayesMean.time{1} ;  
    elseif (delay == 44)
        bins = 65   
         elseif (delay == 5)
        bins = 75   
          naiveBayesMean.time = {0.05:0.1:7.5};   
      time = naiveBayesMean.time{1} ;  
    end    
  labelcount = [];
      PosteriorN2 = zeros(bins,bins);
      LabelN2 = zeros(bins,1);
    for k = 1:size(paths,1)
        path = paths(k,:)
        % path = paths{k}(1,:);
           cd(path)

        naiveBayesPath = [path NBPath '.mat'];
       % naiveBayesPath = [path 'NaiveBayesDecoderGoodTrNoFields.mat']
        load(naiveBayesPath, 'naiveBayesMean')
        PosteriorN2 =  [PosteriorN2 + cell2mat(naiveBayesMean.PosteriorN2)];
       

    end
    PosteriorN2Mean = PosteriorN2/size(paths,1);
   % [MaxPosterior, IndMax]=  max(PosteriorN2Mean);
[MaxPosterior, IndMax]=  max(PosteriorN2Mean,[],2);
          figure
            hold on 

              h = imagesc(time*10',time*10',PosteriorN2Mean');  
               plot(IndMax', 'LineWidth', 2.5, 'Color', 	'w')
           colormap((cool))
           % colormap(jet)
           caxis([0 0.05])
           axis square
                %colormap hot
                colorbar
                % caxis([0 0.4]);
                % TX = ['Time from ' labelStr ' (s)'];
                TX = ['True Time (s)']
                xlabel(TX, 'FontSize', 22);
                ylabel('Decoded time (s)', 'FontSize', 22);
        set(gca,'YDir','reverse')
                 yticks(0:10:bins)
         xticks(0:10:bins)
         yticklabels({0:1:bins/10})
         xticklabels({0:1:bins/10})
         plot(0:10:bins, 0:10:bins, '--k', 'LineWidth', 1.5)
              ax = gca;
              ax.XAxis.FontSize = 20;
              ax.YAxis.FontSize = 20;
             xlim([0 bins])
              ylim([0 bins])
               T = [NBPath(27:end) 'maxPosterior' ]
              % title(T, 'FontSize', 20)
              cd(savepath)
               fileName1 = [  NBPath '-'  T];
               savefig([fileName1 '.fig'])
                print('-painters','-dpng',[fileName1],'-r600');
                  print('-painters','-dpdf',[fileName1],'-r600');
          
            save([NBPath 'IndMaxAvg.mat'], 'IndMax')
 
end