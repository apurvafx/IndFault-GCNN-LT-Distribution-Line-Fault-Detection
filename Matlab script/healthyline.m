
n = 40;

pout = randn(n,1) * 10 + 100;
qout = randn(n,1) * 5 + 50;
vout = randn(n,1) * 2 + 230;
iout = randn(n,1) * 0.5 + 10;

pmuiangle = randn(n,1);
pmuimagnitude = randn(n,1) * 2 + 1;
pmuifrequency = randn(n,1) * 0.1 + 50;

pmuvangle = randn(n,1);
pmuvmagnitude = randn(n,1) * 2 + 230;
pmuvfrequency = randn(n,1) * 0.1 + 50;

T = table(pout, qout, vout, iout, ...
          pmuiangle, pmuimagnitude, pmuifrequency, ...
          pmuvangle, pmuvmagnitude, pmuvfrequency);


writetable(T, 'healthySimulatedLTLineData.csv');

dataStruct = table2struct(T);


jsonText = jsonencode(dataStruct);


fid = fopen('healthySimulatedLTLineData.json', 'w');
fprintf(fid, '%s', jsonText);
fclose(fid);

disp('CSV and JSON files generated successfully!');
