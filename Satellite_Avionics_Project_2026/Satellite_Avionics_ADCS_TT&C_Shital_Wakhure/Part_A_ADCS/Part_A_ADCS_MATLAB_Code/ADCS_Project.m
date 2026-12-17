
%% STEP 1: IMU Dataset Inspection

clc;
clear;
close all;

% Select the CSV dataset from your computer
[file, path] = uigetfile('*.csv', ...
    'Select your Run or Walk dataset');

if isequal(file, 0)
    error('No dataset selected.');
end

filename = fullfile(path, file);

% Import CSV data
T = readtable(filename);

% Display dataset information
disp('====================================');
disp('       IMU DATASET INFORMATION');
disp('====================================');

disp('First 10 rows:');
disp(head(T,10));

disp('Column names:');
disp(T.Properties.VariableNames);

disp('Dataset summary:');
summary(T);

% Display dataset dimensions
[rows, columns] = size(T);

fprintf('\nTotal number of samples: %d\n', rows);
fprintf('Total number of columns: %d\n', columns);

% Check missing values
disp('Missing values in each column:');
disp(sum(ismissing(T)));

disp('Dataset imported successfully!');


%% STEP 2: Detailed Dataset Inspection

clc;
clear;
close all;

%% Import dataset

T = readtable('dataset.csv');

% If your CSV has a different filename, change it above.

%% 1. Identify participants

users = unique(string(T.username));

fprintf('\nTOTAL PARTICIPANTS: %d\n', length(users));

disp('Participant names:');
disp(users);

%% 2. Identify activities

activities = unique(T.activity);

fprintf('\nACTIVITY DISTRIBUTION\n');

for i = 1:length(activities)

    count = sum(T.activity == activities(i));

    if activities(i) == 0
        label = 'Walking';
    elseif activities(i) == 1
        label = 'Running';
    else
        label = 'Unknown';
    end

    fprintf('%s: %d samples\n', label, count);

end

%% 3. Identify wrist distribution

wrists = unique(T.wrist);

fprintf('\nWRIST DISTRIBUTION\n');

for i = 1:length(wrists)

    count = sum(T.wrist == wrists(i));

    if wrists(i) == 0
        label = 'Left wrist';
    elseif wrists(i) == 1
        label = 'Right wrist';
    else
        label = 'Unknown';
    end

    fprintf('%s: %d samples\n', label, count);

end

%% 4. Activity and wrist combinations

fprintf('\nACTIVITY-WRIST COMBINATIONS\n');

for i = 1:length(activities)

    for j = 1:length(wrists)

        count = sum(T.activity == activities(i) & ...
                    T.wrist == wrists(j));

        fprintf('Activity %d, Wrist %d: %d samples\n', ...
            activities(i), wrists(j), count);

    end
end

%% 5. Date information

fprintf('\nDATE INFORMATION\n');

fprintf('First recorded date: %s\n', ...
    string(min(T.date)));

fprintf('Last recorded date: %s\n', ...
    string(max(T.date)));

fprintf('Number of recording dates: %d\n', ...
    length(unique(T.date)));

%% 6. Sensor statistics

sensorData = T{:, ...
    {'acceleration_x','acceleration_y','acceleration_z', ...
     'gyro_x','gyro_y','gyro_z'}};

sensorNames = { ...
    'Acceleration X', ...
    'Acceleration Y', ...
    'Acceleration Z', ...
    'Gyroscope X', ...
    'Gyroscope Y', ...
    'Gyroscope Z'};

MeanValue = mean(sensorData)';
StdDev = std(sensorData)';
Variance = var(sensorData)';
RMS = sqrt(mean(sensorData.^2))';
PeakToPeak = (max(sensorData)-min(sensorData))';

Stats = table(sensorNames', MeanValue, StdDev, ...
    Variance, RMS, PeakToPeak, ...
    'VariableNames', {'Sensor','Mean','StdDev', ...
    'Variance','RMS','PeakToPeak'});

disp('OVERALL SENSOR STATISTICS');
disp(Stats);

writetable(Stats, 'Overall_IMU_Statistics.csv');

fprintf('\nDataset inspection completed!\n');


%% STEP 3: Raw IMU Signal Visualization
% Project: ADCS - Satellite Avionics
% Dataset: Run or Walk

clc;
clear;
close all;

%% 1. Import dataset

[file,path] = uigetfile('*.csv','Select IMU Dataset');

if isequal(file,0)
    error('No file selected.');
end

T = readtable(fullfile(path,file));

% Extract six sensor axes

acc = T{:,{'acceleration_x', ...
           'acceleration_y', ...
           'acceleration_z'}};

gyro = T{:,{'gyro_x', ...
            'gyro_y', ...
            'gyro_z'}};

activity = T.activity;

% Sample index: actual timestamps are unavailable
sample = (1:height(T))';

%% 2. Plot raw accelerometer readings

figure('Name','Raw Accelerometer Data');

subplot(3,1,1);
plot(sample,acc(:,1));
title('Accelerometer X-axis');
ylabel('Sensor Reading');
grid on;

subplot(3,1,2);
plot(sample,acc(:,2));
title('Accelerometer Y-axis');
ylabel('Sensor Reading');
grid on;

subplot(3,1,3);
plot(sample,acc(:,3));
title('Accelerometer Z-axis');
xlabel('Sample Number');
ylabel('Sensor Reading');
grid on;

sgtitle('Raw Three-Axis Accelerometer Data');

saveas(gcf,'Accelerometer_Raw.png');

%% 3. Plot raw gyroscope readings

figure('Name','Raw Gyroscope Data');

subplot(3,1,1);
plot(sample,gyro(:,1));
title('Gyroscope X-axis');
ylabel('Sensor Reading');
grid on;

subplot(3,1,2);
plot(sample,gyro(:,2));
title('Gyroscope Y-axis');
ylabel('Sensor Reading');
grid on;

subplot(3,1,3);
plot(sample,gyro(:,3));
title('Gyroscope Z-axis');
xlabel('Sample Number');
ylabel('Sensor Reading');
grid on;

sgtitle('Raw Three-Axis Gyroscope Data');

saveas(gcf,'Gyroscope_Raw.png');

%% 4. Separate walking and running samples

walk = activity == 0;
run = activity == 1;

%% 5. Compare accelerometer readings

figure('Name','Walking vs Running Accelerometer');

axisNames = {'X-axis','Y-axis','Z-axis'};

for i = 1:3

    subplot(3,1,i);

    plot(find(walk),acc(walk,i));
    hold on;

    plot(find(run),acc(run,i));

    title(['Accelerometer ',axisNames{i}]);
    ylabel('Sensor Reading');
    legend('Walking','Running');
    grid on;

end

xlabel('Sample Number');

sgtitle('Walking vs Running - Accelerometer');

saveas(gcf,'Activity_Accelerometer_Comparison.png');

%% 6. Compare gyroscope readings

figure('Name','Walking vs Running Gyroscope');

for i = 1:3

    subplot(3,1,i);

    plot(find(walk),gyro(walk,i));
    hold on;

    plot(find(run),gyro(run,i));

    title(['Gyroscope ',axisNames{i}]);
    ylabel('Sensor Reading');
    legend('Walking','Running');
    grid on;

end

xlabel('Sample Number');

sgtitle('Walking vs Running - Gyroscope');

saveas(gcf,'Activity_Gyroscope_Comparison.png');

%% 7. Save all figures

fprintf('\nRAW IMU PLOTTING COMPLETED!\n');

fprintf('Generated graphs:\n');
fprintf('1. Accelerometer_Raw.png\n');
fprintf('2. Gyroscope_Raw.png\n');
fprintf('3. Activity_Accelerometer_Comparison.png\n');
fprintf('4. Activity_Gyroscope_Comparison.png\n');


%% STEP 4: Activity-wise IMU Statistical Analysis

clc;

sensorVars = {
    'acceleration_x'
    'acceleration_y'
    'acceleration_z'
    'gyro_x'
    'gyro_y'
    'gyro_z'
};

sensorLabels = {
    'Accel X'
    'Accel Y'
    'Accel Z'
    'Gyro X'
    'Gyro Y'
    'Gyro Z'
};

activityCodes = [0 0 1 1];
wristCodes = [0 1 0 1];

groupNames = [
    "Walking - Left Wrist"
    "Walking - Right Wrist"
    "Running - Left Wrist"
    "Running - Right Wrist"
];

numGroups = 4;
numSensors = 6;
numRows = numGroups * numSensors;

Group = strings(numRows,1);
Sensor = strings(numRows,1);
MeanVal = zeros(numRows,1);
StdDev = zeros(numRows,1);
RMS = zeros(numRows,1);
PeakToPeak = zeros(numRows,1);

stdMatrix = zeros(numGroups,numSensors);

row = 0;

for g = 1:numGroups

    idx = T.activity == activityCodes(g) & ...
          T.wrist == wristCodes(g);

    for s = 1:numSensors

        x = T.(sensorVars{s});
        x = x(idx);
        x = x(~isnan(x));

        row = row + 1;

        Group(row) = groupNames(g);
        Sensor(row) = sensorLabels{s};

        MeanVal(row) = mean(x);
        StdDev(row) = std(x);
        RMS(row) = sqrt(mean(x.^2));
        PeakToPeak(row) = max(x) - min(x);

        stdMatrix(g,s) = std(x);

    end
end

%% Display and save statistical results

statsTable = table(Group, Sensor, MeanVal, ...
    StdDev, RMS, PeakToPeak);

disp(statsTable);

writetable(statsTable, ...
    'Activity_Wrist_IMU_Statistics.csv');

%% Accelerometer standard deviation comparison

figure('Color','w','Position',[100 100 950 500]);

bar(stdMatrix(:,1:3)');

set(gca,'XTickLabel',sensorLabels(1:3));

xlabel('Accelerometer Axis');
ylabel('Standard Deviation');
title('Accelerometer Variation by Activity and Wrist');

legend(groupNames,'Location','best');
grid on;

saveas(gcf,'Accelerometer_Activity_Statistics.png');

%% Gyroscope standard deviation comparison

figure('Color','w','Position',[100 100 950 500]);

bar(stdMatrix(:,4:6)');

set(gca,'XTickLabel',sensorLabels(4:6));

xlabel('Gyroscope Axis');
ylabel('Standard Deviation');
title('Gyroscope Variation by Activity and Wrist');

legend(groupNames,'Location','best');
grid on;

saveas(gcf,'Gyroscope_Activity_Statistics.png');

disp('Step 4 completed successfully!');


%% STEP 5: IMU Moving Average Filtering

clc;
close all;

% Approximate sampling frequency from dataset creator
Fs = 5;

% Three-sample moving average
windowSize = 3;

sensorVars = {
    'acceleration_x'
    'acceleration_y'
    'acceleration_z'
    'gyro_x'
    'gyro_y'
    'gyro_z'
};

sensorLabels = {
    'Accelerometer X'
    'Accelerometer Y'
    'Accelerometer Z'
    'Gyroscope X'
    'Gyroscope Y'
    'Gyroscope Z'
};

% Preserve original dataset
Tfiltered = T;

%% Identify continuous groups
% Do not smooth across date, activity or wrist changes.

segmentStart = [true;
    T.date(2:end) ~= T.date(1:end-1) | ...
    T.activity(2:end) ~= T.activity(1:end-1) | ...
    T.wrist(2:end) ~= T.wrist(1:end-1)];

segmentID = cumsum(segmentStart);

%% Apply moving average to each continuous group

for s = 1:length(sensorVars)

    originalSignal = T.(sensorVars{s});
    filteredSignal = originalSignal;

    for k = 1:max(segmentID)

        idx = (segmentID == k);

        x = originalSignal(idx);

        filteredSignal(idx) = movmean( ...
            x, windowSize, 'Endpoints','shrink');
    end

    Tfiltered.(sensorVars{s}) = filteredSignal;
end

%% Select the longest continuous segment for plotting

segmentValues = unique(segmentID);
segmentLengths = accumarray(segmentID,1);

[~, longestIndex] = max(segmentLengths);

selectedSegment = segmentValues(longestIndex);
idx = segmentID == selectedSegment;

sampleNumber = (1:sum(idx))';

%% Plot accelerometer comparison

figure('Color','w');

for s = 1:3

    subplot(3,1,s);

    plot(sampleNumber,T.(sensorVars{s})(idx), ...
        'Color',[0.65 0.65 0.65]);

    hold on;

    plot(sampleNumber,Tfiltered.(sensorVars{s})(idx), ...
        'b','LineWidth',1.2);

    title(sensorLabels{s});
    xlabel('Sample Number');
    ylabel('Sensor Reading');
    legend('Original','Filtered');
    grid on;
end

sgtitle('Accelerometer: Original vs Filtered');

saveas(gcf,'Accelerometer_Filter_Comparison.png');

%% Plot gyroscope comparison

figure('Color','w');

for s = 4:6

    subplot(3,1,s-3);

    plot(sampleNumber,T.(sensorVars{s})(idx), ...
        'Color',[0.65 0.65 0.65]);

    hold on;

    plot(sampleNumber,Tfiltered.(sensorVars{s})(idx), ...
        'r','LineWidth',1.2);

    title(sensorLabels{s});
    xlabel('Sample Number');
    ylabel('Sensor Reading');
    legend('Original','Filtered');
    grid on;
end

sgtitle('Gyroscope: Original vs Filtered');

saveas(gcf,'Gyroscope_Filter_Comparison.png');

%% Export filtered dataset

writetable(Tfiltered,'Filtered_IMU_Data.csv');

disp('Moving average filtering completed!');
disp('Filtered dataset and comparison graphs saved.');


%% STEP 6: Quantitative Filter Performance Analysis

clc;

sensorVars = {
    'acceleration_x'
    'acceleration_y'
    'acceleration_z'
    'gyro_x'
    'gyro_y'
    'gyro_z'
    };

sensorLabels = {
    'Accelerometer X'
    'Accelerometer Y'
    'Accelerometer Z'
    'Gyroscope X'
    'Gyroscope Y'
    'Gyroscope Z'
    };

n = length(sensorVars);

RawMean = zeros(n,1);
FilteredMean = zeros(n,1);

RawStd = zeros(n,1);
FilteredStd = zeros(n,1);

RawRMS = zeros(n,1);
FilteredRMS = zeros(n,1);

StdReductionPercent = zeros(n,1);

for k = 1:n

    raw = T.(sensorVars{k});
    filtered = Tfiltered.(sensorVars{k});

    RawMean(k) = mean(raw,'omitnan');
    FilteredMean(k) = mean(filtered,'omitnan');

    RawStd(k) = std(raw,'omitnan');
    FilteredStd(k) = std(filtered,'omitnan');

    RawRMS(k) = sqrt(mean(raw.^2,'omitnan'));
    FilteredRMS(k) = sqrt(mean(filtered.^2,'omitnan'));

    StdReductionPercent(k) = ...
        (RawStd(k)-FilteredStd(k))/RawStd(k)*100;

end

%% Create results table with matching dimensions

Sensor = string(sensorLabels(:));

Results = table(Sensor, ...
    RawMean, FilteredMean, ...
    RawStd, FilteredStd, ...
    RawRMS, FilteredRMS, ...
    StdReductionPercent);

disp(Results);

writetable(Results,'Filter_Performance_Results.csv');

disp(Results);

writetable(Results,'Filter_Performance_Results.csv');

%% Plot standard deviation comparison

figure('Color','w');

bar([RawStd FilteredStd]);

set(gca,'XTickLabel',sensorLabels);

ylabel('Standard Deviation');
title('IMU Signal Variation Before and After Filtering');

legend('Original','Filtered','Location','best');
grid on;

saveas(gcf,'Filter_Performance_Comparison.png');

disp('Filter performance analysis completed!');




