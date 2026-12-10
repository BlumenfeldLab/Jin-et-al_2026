dataDir = '\\server2.med.yale.internal\Data27\HNCT_AoA_Study\AoA_Subjects\';
[num text raw] = xlsread([dataDir '\AoA_ERP_Quizzes_Then_Choose.xlsx']);

all_good_diff_key_epochs = [];
mismatches  = [];
creationFunction = 'aoa_get_clicks_and_move_initiations.m';
for session = 1:length(text)
    cd([dataDir '/' text{1,session} '/' text{2,session}])
    analysis_dir = [dataDir '/' text{1,session} '/' text{2,session}];
    disp(['Analyzing subject ' text{1,session} ', '  text{2,session}])
    sessionName = num2str(num(1,session));
    load([sessionName '_goodClickTimes'])
    load([sessionName '_badClickTimes'])
    load([sessionName '_badConfirmTimes'])
    load([sessionName '_goodConfirmTimes'])
    load([sessionName '_good_epoch_designations_quizzes_then_choose.mat'])
    load([sessionName '_bad_epochs'])
    allConfirmTimes = sort([goodConfirmTimes badConfirmTimes]);
    allClickTimes = sort([goodClickTimes badClickTimes]);
    confirm_click_diff = allConfirmTimes-allClickTimes;
    good_epoch_indices = find(bad_epochs == 0);
    goodDiffDurations = confirm_click_diff(good_epoch_indices);
    goodDiffDurationsKeyEpochs = goodDiffDurations(find(~cellfun(@isempty,good_epoch_designations)));
    all_good_diff_key_epochs = [all_good_diff_key_epochs goodDiffDurationsKeyEpochs];
    cd('\\server2.med.yale.internal\data27\HNCT_AoA_Study\Click_Confirm_Differential\')
    mkdir([text{1,session}(1:3) '/' text{2,session}])
    cd([text{1,session}(1:3) '/' text{2,session}])
    if length(goodDiffDurations) ~= length(goodConfirmTimes)
        disp('Dimension mismatch on diff durations');
        mismatches = [mismatches session];
    end
    eval(['save click_initiation_diffs.mat goodClickTimes badClickTimes goodConfirmTimes badConfirmTimes bad_epochs confirm_click_diff goodDiffDurations creationFunction'])

end

