# Citrin_CurrentBiology2027Code
Code for Hippocampal ramping neurons display scalable dynamics for explicit timing during behavioral immobility


%%Most of the code has the name PAC. The terms PAC, TIC, and RiseLLDownL are used interchangeably.

To replicate the data, download the Suite2p Fall.mat files from BioImage Archive and the .txt files from the Github folder. Each Fall.mat file and .txt file corresponds to one session. The txtFile folder is organized by experiment type. The "normal" folder corresponds to data used in (Fig 2, 3, 4, S2-S7, S13). 
To run the code, download the PreProcessing .mat files. For step 1, run the GenerateBehav2PDataStructures_smTrMPFI2Pv1_immSTD100.mat function. This function will call on other functions in the folder. For step 2, run ProcessingAligned2P_immList2.mat this will give you the lick times and the dF/F of each neuron aligned to different behavior events (last lick, cue, reward, lick). From there you should have all the outputs to run the code corresponding to the figures. 


To identify the TICs, run the code in the folder Figure 3 
First step: Run IdentifyRiseDownImmWholePop.mat
To concatenate Rise down tables: IdentifyRiseDownImm_allWholePop.mat
To identify lick on and TICS: quantifyOverlapRiseDown_RiseLLDownL.mat
Make averaged dFF array: makeFRprofileTable_TICs.m (for TICs), /makeFRprofileTable_immWholePop.m (for whole population (Fig S2)). 
Make heatmap of TICs: PlotRiseLLDownL_imm.mat
Make heatmap of whole population ordered by increasing and decreasing neurons: PlotRiseDown_immAllWhole.mat

Email: koricitrin@gmail.com for more questions on how to run the code. 
