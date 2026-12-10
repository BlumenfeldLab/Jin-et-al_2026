clear all; close all; clc
subject_sessions = struct2table(dir('/vast/palmer/pi/blumenfeld/dsj8/AoA_Study/Click_Confirm_Differential/'));

subject_sessions = subject_sessions(3:end,:);
subject_diffs_aware = cell(1,size(subject_sessions,1));
subject_diffs_unaware = cell(1,size(subject_sessions,1));
mean_subject_diffs_aware = zeros(1,size(subject_sessions,1));
mean_subject_diffs_unaware = zeros(1,size(subject_sessions,1));
median_diffs_aware = zeros(1,size(subject_sessions,1));
median_diffs_unaware = zeros(1,size(subject_sessions,1));
for subject = 1:size(subject_sessions,1)
    currentSubject = subject_sessions.name{subject};
    cd(['/vast/palmer/pi/blumenfeld/dsj8/AoA_Study/Click_Confirm_Differential/' currentSubject])
    if isfolder(['/vast/palmer/pi/blumenfeld/dsj8/AoA_Study/Click_Confirm_Differential/' currentSubject '/Day2'])
        cd('Day2')
        load('click_initiation_diffs.mat')
        load(['/vast/palmer/pi/blumenfeld/dsj8/AoA_Study/Click_Confirm_Differential/' currentSubject '/Day2/click_initiation_diffs.mat'])
        load(['/vast/palmer/pi/blumenfeld/dsj8/AoA_Study/Long_Epochs_For_Time_Frequency/' currentSubject '/Day2/' currentSubject '_Day2_good_epoch_designations_quizzes_then_choose.mat'])
        for designation = 1:length(good_epoch_designations)
            if strcmp(good_epoch_designations{designation},'CH') || strcmp(good_epoch_designations{designation},'Aware')
                subject_diffs_aware{subject} = [subject_diffs_aware{subject} goodDiffDurations(designation)];
            end
            if strcmp(good_epoch_designations{designation},'IL') || strcmp(good_epoch_designations{designation},'Unaware')
                subject_diffs_unaware{subject} = [subject_diffs_unaware{subject} goodDiffDurations(designation)];
            end
        end
        cd('../')
    end
    if isfolder(['/vast/palmer/pi/blumenfeld/dsj8/AoA_Study/Click_Confirm_Differential/' currentSubject '/Day3'])

        cd('Day3')
        load('click_initiation_diffs.mat')
        load(['/vast/palmer/pi/blumenfeld/dsj8/AoA_Study/Click_Confirm_Differential/' currentSubject '/Day3/click_initiation_diffs.mat'])
        load(['/vast/palmer/pi/blumenfeld/dsj8/AoA_Study/Long_Epochs_For_Time_Frequency/' currentSubject '/Day3/' currentSubject '_Day3_good_epoch_designations_quizzes_then_choose.mat'])
        for designation = 1:length(good_epoch_designations)
            if strcmp(good_epoch_designations{designation},'CH') || strcmp(good_epoch_designations{designation},'Aware')
                subject_diffs_aware{subject} = [subject_diffs_aware{subject} goodDiffDurations(designation)];
            end
            if strcmp(good_epoch_designations{designation},'IL') || strcmp(good_epoch_designations{designation},'Unaware')
                subject_diffs_unaware{subject} = [subject_diffs_unaware{subject} goodDiffDurations(designation)];
            end
        end
        
        

        cd('../')
    end
    mean_diffs_aware(subject) = mean(subject_diffs_aware{subject});
    mean_diffs_unaware(subject) = mean(subject_diffs_unaware{subject});
    median_diffs_aware(subject) = median(subject_diffs_aware{subject});
    median_diffs_unaware(subject) = median(subject_diffs_unaware{subject});
    
end

subject_sessions = addvars(subject_sessions,subject_diffs_aware','NewVariableNames','subject_diffs_aware');
subject_sessions = addvars(subject_sessions,subject_diffs_unaware','NewVariableNames','subject_diffs_unaware');
subject_sessions = addvars(subject_sessions,mean_diffs_aware','NewVariableNames','mean_diffs_aware');
subject_sessions = addvars(subject_sessions,mean_diffs_unaware','NewVariableNames','mean_diffs_unaware');
subject_sessions = addvars(subject_sessions,median_diffs_aware','NewVariableNames','median_diffs_aware');
subject_sessions = addvars(subject_sessions,median_diffs_aware','NewVariableNames','median_diffs_unaware');
%%
figure; hold on; 
histogram(mean_diffs_aware,'FaceColor','Blue','BinEdges',[200:100:1400]);
histogram(mean_diffs_unaware,'FaceColor','Yellow','BinEdges',[200:100:1400]);
set(gca,'FontSize',24)
title('Mean Click to Confirm Difference')
ylabel('Number of Subjects')
xlabel('Time Between Click and Confirm (ms)')
legend({'Aware','Unaware'})

figure; hold on; 
histogram(median_diffs_aware,'FaceColor','Blue','BinEdges',[200:100:1400]);
histogram(median_diffs_unaware,'FaceColor','Yellow','BinEdges',[200:100:1400]);
set(gca,'FontSize',24)
title('Median Click to Confirm Difference')
ylabel('Number of Subjects')
xlabel('Time Between Click and Confirm (ms)')
legend({'Aware','Unaware'})
   

%% Standard errors of the median

SEMedAware = sqrt(pi/2)*std(median_diffs_aware)/sqrt(length(median_diffs_aware));

SEMedUnaware = sqrt(pi/2)*std(median_diffs_unaware)/sqrt(length(median_diffs_unaware));
