clc;
clear;
close all;
trainPath = 'Training';
valPath   = 'validation';

imgSize = [50 50];   


maleTrain   = dir(fullfile(trainPath,'male','*.jpg'));
femaleTrain = dir(fullfile(trainPath,'female','*.jpg'));

numMale   = length(maleTrain);
numFemale = length(femaleTrain);

totalTrain = numMale + numFemale;
p = [];
t = [];

for i = 1:numMale
    img = imread(fullfile(trainPath,'male',maleTrain(i).name));
    img = imresize(img,imgSize);
    img = rgb2gray(img);
    img = im2double(img);
    
    imgVector = img(:);        
    p = [p imgVector];        
    t = [t 1];                
end


for i = 1:numFemale
    img = imread(fullfile(trainPath,'female',femaleTrain(i).name));
    img = imresize(img,imgSize);
    img = rgb2gray(img);
    img = im2double(img);
    
    imgVector = img(:);
    p = [p imgVector];
    t = [t 0];                 
end

net = perceptron;
net.trainParam.epochs = 50;

net = train(net,p,t);

w = net.IW{1,1};
b = net.b{1};

a = net(p);
error = t - a;

disp(['Training Accuracy: ',num2str(sum(a==t)/length(t)*100),' %']);

maleVal   = dir(fullfile(valPath,'male','*.jpg'));
femaleVal = dir(fullfile(valPath,'female','*.jpg'));

p_val = [];
t_val = [];


for i = 1:length(maleVal)
    img = imread(fullfile(valPath,'male',maleVal(i).name));
    img = imresize(img,imgSize);
    img = rgb2gray(img);
    img = im2double(img);
    
    p_val = [p_val img(:)];
    t_val = [t_val 1];
end

for i = 1:length(femaleVal)
    img = imread(fullfile(valPath,'female',femaleVal(i).name));
    img = imresize(img,imgSize);
    img = rgb2gray(img);
    img = im2double(img);
    
    p_val = [p_val img(:)];
    t_val = [t_val 0];
end


a_val = net(p_val);

disp(['Validation Accuracy: ',num2str(sum(a_val==t_val)/length(t_val)*100),' %']);