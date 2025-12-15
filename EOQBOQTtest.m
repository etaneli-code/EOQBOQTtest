BOQ = readtable("C:\Users\esert\Downloads\T-Test Data - BEFORE.csv");
EOQ = readtable("C:\Users\esert\Downloads\T-Test Data - AFTER.csv");

numCols = width(BOQ);
BOQ.Properties.VariableNames = cellstr(string(1:numCols));
numCols = width(EOQ);
EOQ.Properties.VariableNames = cellstr(string(1:numCols));


Joined = innerjoin(BOQ, EOQ, 'LeftKeys', 1, 'RightKeys', 1);

nopid = Joined(:, 2:end);

meanTable = mean(nopid);


BOQ = table2array(nopid(:, 1:66));    
EOQ = table2array(nopid(:, 67:132));  

numQuestions = size(BOQ, 2);
pVals = zeros(numQuestions, 1);
hVals = zeros(numQuestions, 1);
meanDiffs = zeros(numQuestions, 1);


for k = 1:numQuestions
    [hVals(k), pVals(k)] = ttest(BOQ(:,k), EOQ(:,k));
    meanDiffs(k) = mean(EOQ(:,k) - BOQ(:,k));
end

questionNums = 2:(numQuestions+1);  
resultTable = table(questionNums', pVals, hVals, meanDiffs, 'VariableNames', {'Question','p_value','Significant','MeanChange'});
disp(resultTable)

% Sort by absolute value of mean change, descending
[~, idx] = sort(abs(resultTable.MeanChange), 'descend');
sortedByMeanChange = resultTable(idx, :);

[~, idx] = sort(resultTable.p_value, 'ascend');
sortedByPValue = resultTable(idx, :);

N = 5; % How many to display
head(sortedByMeanChange, N) % Top 5 largest changes
head(sortedByPValue, N)     % Top 5 most significant

size(Joined)

size(resultTable)
