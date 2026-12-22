%%code to see if TICs are interneurons

function checkIfInt(paths, filename, tablepath)

cd(tablepath)
load('RiseLastLickDownLickNeurons.mat')
FileNamesKeep = [];
TIC_PyrKeep = [];
logPyrTIC_Cat = [];
countINT = 0;
countPyr = 0; 
    for k =1:size(paths,1)
        cd(paths(k,:))
        InfoName = [filename(k,:) '_Info.mat'];
        load(InfoName)
        totalneur = 1:length(autoCorr.isInterneuron)
       InterneuronInd =  autoCorr.isInterneuron;
       interneurons = totalneur(logical(InterneuronInd));
        PyrInd =  autoCorr.isPyrneuron;
      Pyrneurons = totalneur(logical(PyrInd));

        tf = strcmp(filename(k,1:16),RiseLLDownLickNeuronID.rec_name(:,1));
        TIC_sess = RiseLLDownLickNeuronID.neu_id(tf,:);

        
        TIC_Pyr = intersect(Pyrneurons, TIC_sess);

        countPyr = [countPyr + length(TIC_Pyr) ];

         TIC_INT = intersect(interneurons, TIC_sess);

        countINT = [countINT + length(TIC_INT)];

        logPyrTIC = [];
        for n = 1:length(TIC_sess)
        logPyrTIC(n,:) = sum(Pyrneurons== TIC_sess(n));
        
        end

        logPyrTIC_Cat = [logPyrTIC_Cat; logPyrTIC];
        FileNamesKeep = [FileNamesKeep; (repmat(filename(k,1:16), length(TIC_Pyr),1))];
        TIC_PyrKeep =  [TIC_PyrKeep;TIC_Pyr];

        % if length(TIC_INT) > 0 
        %     'stop'
        %     filename(k,1:16)
        %   prop =   length(TIC_INT)/length(TIC_sess)
        % end
    end
   logPyrTIC_Cat = logical(logPyrTIC_Cat);
    neu_id = TIC_PyrKeep;
    rec_name =    FileNamesKeep;
   RiseLLDownLickNeuronID = table(rec_name, neu_id);
   cd(tablepath)
   save('TICnoInt.mat', 'RiseLLDownLickNeuronID')
    save('IndexTIC_pyr.mat', 'logPyrTIC_Cat') 
'stop'
end