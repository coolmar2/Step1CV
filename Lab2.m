% Omar Mostafa Lab 2

%Scan the excel
A = xlsread('Lab2 Test.xlsx');

%Add all the values above 100
greater = A(A > 100);

%Finds the sum
total_sum = 0;
for i = 1:numel(greater)
    total_sum = sumTwoNumbers(total_sum, greater(i));
end

%Counts the amount of numbers
countValues = numel(greater);

%Finds the mean
meanValues = sumValues/countValues;


squared_diff = (greater - meanValues).^2; % Square differences from the mean
variance = sum(squared_diff) / (countValues - 1); % Sample variance
std_deviation = sqrt(variance); % Standard deviation


%Prints all the values
fprintf('Sum of values > 100: %.2f\n', sumValues);
fprintf('Count of values > 100: %d\n', countValues);
fprintf('Mean of values > 100: %.2f\n', meanValues);
fprintf('Standard Deviation of values > 100: %.2f\n', std_deviation);


function result = sumTwoNumbers(a, b)
    % This function takes two input arguments and finds the sum
    result = a + b;
end
