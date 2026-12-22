% 
 fr_profile_path = ['Z:\Kori\immobile_code\RiseDown\FR_profiles\Variable\D9\RiseLLDownL\FRprofileTable_alignLastLick.mat'];
 save_path2 = ['Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\D9\RiseLLDownL\'];
    load(fr_profile_path, 'avgFR_profile', 'avgFR_profile_4555', 'avgFR_profile_3545', 'avgFR_profile_34', 'avgFR_profile_56', 'neu_id', 'rec_name', 'timeStepRun');

load('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\D9\RiseLLDownL\avgFRProfile_PeakAndTau3.mat')
timeStepRun = [-3:0.002:6.998];

 for trtype =  1:4
 if trtype == 1 
     avgFR_profile = avgFR_profile_3545;
     locPeak = PyrRisePeak_3545.loc;
     ampPeak = PyrRisePeak_3545.amp;
     locTrough = PyrRiseTrough_3545.loc;
     ampTrough = PyrRiseTrough_3545.amp;
     tau_est =[];
     % cd('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\D9\RiseLLDownL\Tau_63\plots3545\')
 elseif trtype == 2
       avgFR_profile = avgFR_profile_56;
      locPeak = PyrRisePeak_56.loc;
      ampPeak = PyrRisePeak_56.amp;
      locTrough = PyrRiseTrough_56.loc;
      ampTrough = PyrRiseTrough_56.amp;
      tau_est =[];
      % cd('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\D10\RiseLLDownL\Tau_63\plots56\')
  elseif trtype == 3
       avgFR_profile = avgFR_profile_34;
      locPeak = PyrRisePeak_34.loc;
      ampPeak = PyrRisePeak_34.amp;
      locTrough = PyrRiseTrough_34.loc;
      ampTrough = PyrRiseTrough_34.amp;
      tau_est =[];
 % cd('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\D10\RiseLLDownL\Tau_63\plots34\')
   elseif trtype == 4
       avgFR_profile = avgFR_profile_4555;
      locPeak = PyrRisePeak_4555.loc;
      ampPeak = PyrRisePeak_4555.amp;
      locTrough = PyrRiseTrough_4555.loc;
      ampTrough = PyrRiseTrough_4555.amp;
      tau_est =[];
 % cd('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\D10\RiseLLDownL\Tau_63\plots4555\')
 end

    for n = 1:size(locPeak,2)

    threshold = ampPeak(n) - 0.632 * (ampPeak(n) - ampTrough(n));
    idx_tau = find(avgFR_profile(n,locPeak(n):locTrough(n)) < threshold, 1, 'first');
    tauloc = idx_tau+locPeak(n);
    tau_est(n,:) = (timeStepRun(tauloc) - timeStepRun(locPeak(n)));

    % figure
    %  hold on
    % plot(avgFR_profile(n,:), 'LineWidth', 2)
    % xline(locPeak(n), 'LineWidth', 1.5)
    % xline(locTrough(n), 'LineWidth', 1.5)
    % xline(tauloc, 'r', 'LineWidth',1.2)
    % yline(threshold, '--r', 'LineWidth',1.2)
    % xticklabels({'-3' '-2' '-1' '0' '1' '2' '3' '4' '5' '6' '7'})
    % ylabel('dFF Normalized')
    % set(gca, 'FontSize', 18)
    % xlim([500 5000])
    % xlabel('Time from last lick (s)')
    % T = ['tau =' num2str(round(tau_est(n),3))  'neur' num2str(n)]
    % title(T)
    %  TT = ['neur' num2str(n)];
    %  savefig([TT '.fig'])
    %  print('-painters','-dpng',[TT],'-r600');
    end
    % close all
     if trtype == 1 
      tau_est_3545 =   tau_est;
     elseif trtype == 2
     tau_est_56 =   tau_est;
      elseif trtype == 3
     tau_est_34 =   tau_est;
      elseif trtype == 4
     tau_est_4555 =   tau_est;
     end

 end


 
 
   cd('Z:\Kori\immobile_code\RiseDown\tables\2025-05to05\Variable\D9\RiseLLDownL\Tau_63\')
 % save('Tau63Values.mat', 'tau_est_56', 'tau_est_3545', 'tau_est_4555', 'tau_est_34')
% load('Tau63Values.mat', 'tau_est_56', 'tau_est_3545', 'tau_est_4555', 'tau_est_34')

 a = 0.93;
 b = 1.07;
 X1 = (b-a).*rand(size(tau_est_34,1),1) + a;
X2 = X1*2;
Y = [{tau_est_34}  {tau_est_4555}];
X = [{X1} {X2}];

figure
hold on
 
plot([X1(:)';X2(:)'], [tau_est_34(:)';tau_est_4555(:)'], 'Color', [0.5 0.5 0.5])
    c =  bar(1, mean(tau_est_34))
     set(c,'FaceColor', 'k' ,'FaceAlpha', 0.6); 
     c =  bar(2, mean(tau_est_4555))
     set(c,'FaceColor', [0 0.4470 0.7410] ,'FaceAlpha', 0.6); 

     % errorbar(1,mean(tau_est_34),SEM_E, 'LineWidth',3, 'Color',[0,0, 0]);
     % errorbar(2,mean(tau_est_4555),SEM_L, 'LineWidth',3, 'Color',[0,0, 0]);
     scatter(X1, tau_est_34, 120, MarkerFaceColor =  [0.2 0.2 0.2] , MarkerEdgeColor='w')
     scatter(X2, tau_est_4555, 120, MarkerFaceColor =  [0 0.4470 0.7410], MarkerEdgeColor='k')
     ylabel('Tau (s)')
xlim([0 3])
xticks(0:1:3)
xticklabels({'' '3-4s', '4.5-5.5s', ''})
set(gca, "FontSize", 20)
T = ['Decay-63%']
title(T)
savename  = [T 'barscatter']
savefig([savename '.fig'])
print('-painters','-dpng', [savename '.png'], '-r600')

f = figure;
f.Position = [350 350 380 400];
hold on 

for Stages = 1:2
b = boxchart(X{Stages}, Y{Stages})

if Stages == 1
b.BoxFaceColor = 'k'; 
elseif  Stages == 2
b.BoxFaceColor = [0 0.4470 0.7410]; 
end
xticks(0:1:3)
xticklabels({'' '3-4s' '4.5 to 5.5s' ''})
xlim([0 3])
ylim([0 5.5])
set(gca, 'FontSize', 18)
ylabel('Tau (s)')
T = ['Decay-63%' 'Day9']
title(T)
savefig([T '.fig'])
print('-painters','-dpng', [T '.png'], '-r600')

end

figure
hold on
 
plot([X1(:)';X2(:)'], [tau_est_3545(:)';tau_est_56(:)'], 'Color', [0.5 0.5 0.5])
    c =  bar(1, mean(tau_est_3545))
     set(c,'FaceColor', 'k' ,'FaceAlpha', 0.6); 
     c =  bar(2, mean(tau_est_56))
     set(c,'FaceColor', [0 0.4470 0.7410] ,'FaceAlpha', 0.6); 

      % errorbar(1,mean(tau_est_34),SEM_E, 'LineWidth',3, 'Color',[0,0, 0]);
      % errorbar(2,mean(tau_est_4555),SEM_L, 'LineWidth',3, 'Color',[0,0, 0]);
     scatter(X1, tau_est_3545, 120, MarkerFaceColor =  [0.2 0.2 0.2] , MarkerEdgeColor='w')
     scatter(X2, tau_est_56, 120, MarkerFaceColor =  [0 0.4470 0.7410], MarkerEdgeColor='k')
     ylabel('Tau (s)')
     axis square
xlim([0 3])
xticks(0:1:3)
xticklabels({'' '3.5-4.5s', '5-6s', ''})
set(gca, "FontSize", 20)
T = ['Decay-63%']
title(T)
savename  = [T 'barscatter']
savefig([savename '.fig'])
print('-painters','-dpng', [savename '.png'], '-r600')

f = figure;
f.Position = [350 350 380 400];
hold on 

for Stages = 1:2
b = boxchart(X{Stages}, Y{Stages})

if Stages == 1
b.BoxFaceColor = 'k'; 
elseif  Stages == 2
b.BoxFaceColor = [0 0.4470 0.7410]; 
end
xticks(0:1:3)
xticklabels({'' '3-4s' '4.5 to 5.5s' ''})
xlim([0 3])
ylim([0 5.5])
set(gca, 'FontSize', 18)
ylabel('Tau (s)')
T = ['Decay-63%' 'Day9']
title(T)
savefig([T '.fig'])
print('-painters','-dpng', [T '.png'], '-r600')

end
