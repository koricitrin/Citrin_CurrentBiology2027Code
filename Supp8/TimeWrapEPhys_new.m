
  FRProf = ['Z:\Kori\immobile_code\Ephys\Oct2026\'] 
cd(FRProf)
      load('Z:\Kori\immobile_code\Ephys\Oct2026\FRprofileTable_alignLastLickTIC_Pyr.mat')
        % load('FRprofileTable_alignLastLickdffgf.mat')
  
timeStepRun = timeStepRun/1250;
% ca_aligned : [T x N x Trials]
% time_aligned : [T x 1], e.g. -1:0.1:2
% lickLatency(tr) : time from cue to first lick for this trial
LTtarget = 1;  % warp cue→lick to 1 second

 
% Choose how many samples you want in the warped trace
nWarp = 2800; %%change from 2500 3/12
warpTime = linspace(0, LTtarget, nWarp);  % warped timeline starting at cue

 fs = 1250;

for trtype = 1:2


    cueT = 0;
    if trtype == 1 
     lickT =  find(timeStepRun == (5.2))- find(timeStepRun == 0);
    % lickT = 5.186*fs;
    ca_seg = avgFR_profile_4555(:,find(timeStepRun == 0):find(timeStepRun == 7)); %%remove the bef time

    seg_pre = avgFR_profile_4555(:,find(timeStepRun == -2):find(timeStepRun == 0));
    seg_post = avgFR_profile_4555(:,find(timeStepRun == (5.2)):find(timeStepRun == 7));
    elseif trtype == 2

    lickT =  find(timeStepRun == (6.3)) - find(timeStepRun == 0);;
    % lickT =  6.3588*fs;
    ca_seg = avgFR_profile_67(:,find(timeStepRun == 0):find(timeStepRun == 7)); %%remove the bef time


    seg_pre = avgFR_profile_67(:,find(timeStepRun == -2):find(timeStepRun == 0));
    seg_post = avgFR_profile_67(:,find(timeStepRun == (6.3)):find(timeStepRun == 7));
   
    end
 t_orig =  1:length(ca_seg)

    LTtrial = lickT;   % cue→lick latency

    if LTtrial <= 0 || isnan(LTtrial)
        continue
    end

    % % -------- FEED ONLY POST-CUE TIMES --------
    % idx_post = find(time_aligned >= 0);
    % 
    % t_orig = time_aligned(idx_post);              % post-cue times
    % ca_seg = squeeze(ca_aligned(idx_post,:,tr));  % [postSamples x neurons]

    % -------- Compute warped time axis --------
    t_warp = t_orig * (LTtarget / LTtrial);

    % -------- Warp calcium by interpolation --------
    for neur = 1:size(ca_seg) 
    warpedCa(neur,:) = interp1(t_warp, ca_seg(neur,:), warpTime, 'linear', 'extrap');
    end

    if trtype == 1 
     warpedCa4555 =  warpedCa;
     PrePost4555 = [(seg_pre), (warpedCa4555), (seg_post)];
    elseif trtype == 2
     warpedCa67 =  warpedCa;
      PrePost67 = [(seg_pre), (warpedCa67), (seg_post)];
     
    end
   clear warpedCa seg_pre seg_post
end

save('TimewarpMatrix.mat', 'warpedCa4555', 'warpedCa67', 'PrePost4555', 'PrePost67')




 c = winter(10);
figure
hold on
 

Mean4555 = mean(PrePost4555);
Mean3545Norm =  (Mean4555 - min(Mean4555))/(max(Mean4555) - min(Mean4555));
Mean67 = mean(PrePost67);
Mean56Norm =  (Mean67 - min(Mean67))/(max(Mean67) - min(Mean67));

 avg_data = (Mean4555);
  x = 1:size(avg_data,2);
 std_data = std(PrePost4555, 0,1,'omitnan')
 std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)],  'k', 'FaceAlpha',0.3)
plot(x, avg_data, 'k', 'LineWidth', 4)


 avg_data = (Mean67);
  x = 1:size(avg_data,2);
 std_data = std(PrePost67, 0,1,'omitnan')
 std_data = std_data/ sqrt(15);
fill([x, flip(x)], [avg_data+std_data, flip(avg_data-std_data)],  [0 0.4470 0.7410], 'FaceAlpha',0.3)
plot(x, avg_data, 'Color', [0 0.4470 0.7410], 'LineWidth', 4)
% plot(mean(PrePost4555), 'LineWidth', 2, 'Color', c(7,:))
% plot(mean(PrePost56), 'LineWidth', 2, 'Color', c(10,:))
  % legend({'3-4s', '3.5-4.5s', '4.5-5.5s', '5-6s'}, 'Location', 'best')
 legend({'','4.5-5.5s', '','6-7s'}, 'Location', 'best')
 xlim([0 4800])
xticks([0 800 3600])
xticklabels({' ' 'Last Lick' 'First Lick'})
xlabel('Norm. time')
ylabel('spikes')
ylim([0 0.7])
T = ['Time warped']
title(T)
TT = [ T 'normTogether'  ]
axis square
set(gca, 'FontSize', 16)
  savefig([ TT '.fig'])
  print('-painters','-dpng',[ TT],'-r600');
  print('-painters','-dpdf',[ TT],'-r600');