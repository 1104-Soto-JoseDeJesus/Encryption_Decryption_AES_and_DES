%The audio file downloaded is a M4A file we convert it to wav with this

clear;
clc;

[y, Fs] = audioread('speech.m4a');

audiowrite('speech.wav', y, Fs);