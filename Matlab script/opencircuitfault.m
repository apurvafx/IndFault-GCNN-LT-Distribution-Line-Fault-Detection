n_samples = 40;
data = cell(n_samples, 10);

for idx = 1:n_samples
    set_param('opencircuit/Three-Phase Breaker', ...
              'SwitchTimes', '[0.1 0.2]',...
              'InitialState', 'Closed');        
    
    out = sim('opencircuit');
    
   
    data{idx,1} = out.pout.Data;
    data{idx,2} = out.qout.Data;
    data{idx,3} = out.vout.Data;
    data{idx,4} = out.iout.Data;
    data{idx,5} = out.pmuiangle.Data;
    data{idx,6} = out.pmuimagnitude.Data;
    data{idx,7} = out.pmuifrequency.Data;
    data{idx,8} = out.pmuvangle.Data;
    data{idx,9} = out.pmuvmagnitude.Data;
    data{idx,10} = out.pmuvfrequency.Data;
    
    fprintf('Open-Circuit Run %d completed\n', idx);
end


T = cell2table(data, 'VariableNames', ...
    {'pout','qout','vout','iout','pmuiangle','pmuimagnitude','pmuifrequency',...
     'pmuvangle','pmuvmagnitude','pmuvfrequency'});


writetable(T, 'OpenCircuitDataset.csv');


jsonText = jsonencode(T);  
fid = fopen('OpenCircuitDataset.json', 'w');
if fid == -1
    error('Cannot create JSON file');
end
fwrite(fid, jsonText, 'char');
fclose(fid);

fprintf('Open-Circuit dataset saved as CSV and JSON ✅\n');
