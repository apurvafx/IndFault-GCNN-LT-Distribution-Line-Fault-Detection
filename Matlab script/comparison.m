
healthy = readtable('healthySimulatedLTLineData.csv');
faulty = readtable('FaultyDataset.csv');
faulty2 = readtable('NoisyDataset40.csv');  
healthy2 = readtable('OpenCircuitDataset.csv'); 


disp('Variables in healthy dataset:');
disp(healthy.Properties.VariableNames);
disp('Variables in faulty dataset:');
disp(faulty.Properties.VariableNames);
disp('Variables in faulty2 dataset:');
disp(faulty2.Properties.VariableNames);
disp('Variables in healthy2 dataset:');
disp(healthy2.Properties.VariableNames);


varName = 'iout_1';  
datasets = {healthy, faulty, faulty2, healthy2};
datasetNames = {'Healthy', 'Faulty', 'Faulty2', 'Healthy2'};
colors = {'b', 'r', 'g', 'k'};

varExists = cellfun(@(d) ismember(varName, d.Properties.VariableNames), datasets);

if all(varExists)
    figure;
    hold on;
    for i = 1:numel(datasets)
        plot(datasets{i}.(varName), colors{i}, 'LineWidth', 1.5);
    end
    xlabel('Time');
    ylabel(varName);
    legend(datasetNames, 'Location', 'Best');
    title(['Comparison of ', varName, ' across Four Datasets']);
    grid on;
else
    error(['Variable "', varName, '" not found in all datasets.']);
end
