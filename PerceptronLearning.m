clc;
clear all;
net = perceptron;
net.trainParam.epochs=10;
p = [[2;2] [1;-2] [-2;2] [-1;1]]
t=[0 1 0 1]
net = train(net,p,t);
w=net.iw{1,1},b=net.b{1};
a = net(p)
error = t-a
