%Generates sinetable.h file 
%The array sinetable contains one period of a sinusoid
%ECET 339 - Digital Signal Processing
 
clear all;
  
TABLE_LEN = 512;   % length of the look-up table
A = 9830; % amplitude of the sinusoid to achieve 0.3 in Q1.15 format

 
n = [0:1:TABLE_LEN-1];
sine = round(A*sin(2*pi*n/TABLE_LEN));
 
figure;
plot(sine);
 
fid = fopen('.\sinetable.h', 'wt');
fprintf(fid, '#define SINE_TABLE_LEN %d\n', TABLE_LEN);
 
fprintf(fid, 'int sinetable[SINE_TABLE_LEN]={');
for i=1:TABLE_LEN-1
  fprintf(fid, '%d,', sine(i));
  if mod(i,16) == 0
    fprintf(fid, '\n');
  end    
end    
fprintf(fid, '%d};\n', sine(TABLE_LEN));
fclose(fid);
