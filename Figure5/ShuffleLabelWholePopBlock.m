function ShuffleLabelWholePopBlock(paths, trLength, NB_Path)  
 %good =1 , bad = 0 
   for i = 1:size(paths,1)
       cd(paths(i,:))
    
    naiveBayesPath = [paths(i,:) NB_Path '.mat']
   % naiveBayesPath = [paths(i,:) 'NaiveBayesDecoderAllTrWholePop10.mat']
    load(naiveBayesPath, 'naiveBayes')
    
    if (trLength == 1)
      nBins1 = 55; 
      time = [0.05:0.1:5.5]';
      decodedErrShuf = zeros(55,1);
      
    elseif (trLength == 2)
    nBins1 = 75;
    time = [0.05:0.1:7.5]';
    decodedErrShuf = zeros(75,1);     
    elseif (trLength == 3)
    nBins1 = 30;
    time = [0.05:0.1:3]';
    decodedErrShuf = zeros(30,1);     
   
     
    end

        label = naiveBayes.labelN2{1};
        trs = size(label,1)/nBins1;
        templabel = reshape(label, [nBins1, trs]);
    
        for j = 1:trs
        labelRandTr = datasample(templabel(:,j),nBins1, 'Replace',false);
       decodedErrShuff =  labelRandTr - time; 
       decodedErrShuf = [decodedErrShuf + decodedErrShuff];
        end
       decodedErrShuf  =  decodedErrShuf/trs;
           
        labelN2Tmp = reshape(naiveBayes.labelN2{1},nBins1,[]);
        LabelN2Mode = mode(labelN2Tmp,2);
        
        
   SaveShufName = [NB_Path  'Shuf.mat']
   
   SaveLabelName = [NB_Path  'Label.mat']
    save(SaveShufName, "decodedErrShuf")
   save(SaveLabelName, "LabelN2Mode")

       
   
   
   
   clear   decodedErrShuf
  end
    
end