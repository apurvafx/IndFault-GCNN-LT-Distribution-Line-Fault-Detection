
n_samples = 40;  

data = cell(n_samples, 10);
fault_cases = {
    struct('FaultA','on','FaultB','off','FaultC','off','GroundFault','on'),  
    struct('FaultA','on','FaultB','on','FaultC','off','GroundFault','off'), 
    struct('FaultA','on','FaultB','on','FaultC','on','GroundFault','off')   
};

for idx = 1:n_samples
   
    fault_cfg = fault_cases{randi(numel(fault_cases))};
    
    
    FaultResistance = rand()*0.5 + 0.01; 
    GroundResistance = rand()*0.5 + 0.01;
    SwitchTimes = [0.1];  

    set_param('faultline/Three-Phase Fault', ...
        'FaultA', fault_cfg.FaultA, ...
        'FaultB', fault_cfg.FaultB, ...
        'FaultC', fault_cfg.FaultC, ...
        'GroundFault', fault_cfg.GroundFault, ...
        'FaultResistance', num2str(FaultResistance), ...
        'GroundResistance', num2str(GroundResistance), ...
        'SwitchTimes', mat2str(SwitchTimes));
    
    
    out = sim('faultline');
    
    
    data{idx,1} = out.iout.Data;
    data{idx,2} = out.vout.Data;
    data{idx,3} = out.pout.Data;
    data{idx,4} = out.qout.Data;
    data{idx,5} = out.pmuimagnitude.Data;
    data{idx,6} = out.pmuiangle.Data;
    data{idx,7} = out.pmuifrequency.Data;
    data{idx,8} = out.pmuvmagnitude.Data;
    data{idx,9} = out.pmuvangle.Data;
    data{idx,10} = out.pmuvfrequency.Data;
    
    fprintf('Fault run %d completed\n', idx);
end


varNames = {'iout','vout','pout','qout','pmuimagnitude','pmuiangle','pmuifrequency','pmuvmagnitude','pmuvangle','pmuvfrequency'};
T = cell2table(data, 'VariableNames', varNames);

writetable(T, 'FaultyDataset.csv');
jsonStr = jsonencode(T);
fid = fopen('FaultyDataset.json','w');
fwrite(fid, jsonStr, 'char');
fclose(fid);
