
n_samples = 40;

varNames = {'pout', 'qout', 'vout', 'iout', ...
            'pmuiangle', 'pmuimagnitude', 'pmuifrequency', ...
            'pmuvangle', 'pmuvmagnitude', 'pmuvfrequency'};


data = cell(n_samples, numel(varNames));

for idx = 1:n_samples

    noiseSeed = randi([1 1e6]);
    assignin('base', 'noiseSeed', noiseSeed);

    sim('noisyLine');
    
    for v = 1:numel(varNames)
        val = evalin('base', varNames{v});

        if isa(val, 'timeseries')
            data{idx, v} = val.Data;
        else
            data{idx, v} = val;
        end
    end
    
    fprintf('Simulation run %d completed\n', idx);
end

n_samples = size(data, 1);
n_vars = numel(varNames);
noisy_data = cell(size(data));
noise_level = 0.02;

for i = 1:n_samples
    for j = 1:n_vars
        original_signal = data{i, j};
        
        
        noise_amplitude = noise_level * mean(abs(original_signal(:)));
        
        
        noise = noise_amplitude .* randn(size(original_signal));
        
        noisy_data{i, j} = original_signal + noise;
    end
end


T = cell2table(noisy_data, 'VariableNames', varNames);
writetable(T, 'NoisyDataset40.csv');
disp('Noisy dataset saved as NoisyDataset40.csv');


meta_struct = struct();
meta_struct.description = 'Noisy LT line dataset - Gaussian noise added to all signals.';
meta_struct.n_samples = n_samples;
meta_struct.variables = varNames;
meta_struct.file_csv = 'NoisyDataset40.csv';
meta_struct.sample_data_format = 'Each cell contains noisy timeseries vector per variable per sample.';


for k = 1:n_vars
    meta_struct.sample_structure.(varNames{k}) = noisy_data{1, k};
end


json_text = jsonencode(meta_struct);
fid = fopen('NoisyDataset40.json', 'w');
fprintf(fid, '%s', json_text);
fclose(fid);
disp('JSON metadata saved as NoisyDataset40.json');
