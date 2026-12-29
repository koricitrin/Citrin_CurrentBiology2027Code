function [NumCorrect1,percentRewardCtrl] = calPercReward(Paths,recSessionsALMusc,mazeSessArr,injectionSess)

 ImmobileRecordingListNT;

    for i = 1:length(recSessionsALMusc)
        ind = findstr(Paths(i,:),'\');
        recName = Paths(i,ind(end-1)+1:ind(end)-1);

        %folderPath = 'Z:\Kori\ImmobileTaskExperiment\ANMC120\A120-20220528'
        %file = "Z:\Kori\ImmobileTaskExperiment\ANMC120\A120-20220528"
        %[filepath,name,ext] = fileparts(file);

        %control session 
        % %%Load txt file for a session, convert to string 

        fileName = [recName '-0' num2str(recSessionsALMusc(i))];
        pathTmp = [Paths(i,:) fileName '\'];
        disp(['Session ' num2str(recSessionsALMusc(i))]);
    
        fileNameT = [fileName 'T.txt'];
        text1 = fileread(fileNameT);
        string(text1);
        strtext1 = string(text1);
        strtext1 = split(strtext1);

        % % %% Extract NT statements and separate into rows
         NTtxt = ("$NT,");
         NTs1 = contains(strtext1,NTtxt);
         NTSession1 = strtext1(NTs1);


        % %  %split the 1 row $NT into 4 columns
         for k=1:size(NTSession1, 1)
            NTtrial1 = NTSession1(k,:);
             NTtrials1 =  strsplit(NTtrial1, ',');
            NToutput1(i,:) = NTtrials1; 
            NTsplit1 = NToutput1;
         end
        %  
        % % get just rewarded column and covert to num
         Rewardedstr1(i) = NTsplit1(:,3);

         for k=1:size(Rewardedstr1, 1)
             rewTrl1 = Rewardedstr1(i,:);
             rewTrls1 = str2num(rewTrl1);
             Rewards1(i,:) = rewTrls1;
             Rewarded1 = Rewards1;
         end

         NumCorrect1(i) = sum(Rewarded1(:) == 1);

         percentRewardCtrl(i) = (NumCorrect1 / size(Rewarded1,1))*100;
    end
    
    save([pathTmp fileName '_percReward.mat'],'NumCorrect1','percentRewardCtrl');
end