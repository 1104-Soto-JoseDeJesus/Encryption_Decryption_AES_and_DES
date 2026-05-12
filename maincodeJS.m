% EE 463 Take Home Exam 2
% Main Script
% Name: Jose De Jesus Soto

clear;
close all;
clc;
addpath(genpath(pwd));

%%Note if this is run, please have the AES and DES folders unzipped
%%please make a results folder

%%%Questions 1 foe exam 2
%%Question 1.1
%Part i) loading the image given
CamManImage = imread('cameraman.tif');
%need this part or we run into failures in actually getting a good
%looking image like the originol
OrigSizee = size(CamManImage);

%Part ii) Converting to byte stream
%here we convert the image ito a byte stream from the loaded matrix
%from previous step so its just a vector
CamManImage_BYTESTREAM = uint8(CamManImage(:));

%Part iii) Showing Image
figure;
imshow(CamManImage);
title('Original Image');
%Added this to keep all results saved, just takes the CamManImage
%and puts it in results folder
saveas(gcf, fullfile('results', 'original_image.png'));

%%End of question 1.1

%%Question 1.2
%Part i)
%Setting the DES key from the exam insturctions
ourDESkey = uint8('8bytekey');

%Here we encrypt the image using our Reference_DES script
%Note Reference_DES is altered form of the provided code in week 15
IMAGE_ENCRYPTION_DES = Reference_DES(CamManImage_BYTESTREAM, ourDESkey, 'encrypt');

%Part ii)
%Now we are decrypting the encrypted image from before also using
%Reference_DES, note that this is actually still just the stream though
IMAGE_DECRYPTION_DES = Reference_DES(IMAGE_ENCRYPTION_DES, ourDESkey, 'decrypt');

%Part iii)
%making the encrypted image steam back into a matrix for display
%since encryption added some bits we remove them
OnlyOrignalByteCT = IMAGE_ENCRYPTION_DES(1:numel(CamManImage));
ENCRYPTEDimage = reshape(OnlyOrignalByteCT, OrigSizee);
%making the decrypted byte stream back into a matrix to display
DECRYPTEDimage = reshape(IMAGE_DECRYPTION_DES, OrigSizee);

%Displaying all 3 images in figures to compare
%Just makes one figure area and places the images in order
%original, encrypted, decrypted etc. for display
figure;
subplot(1,3,1);
imshow(CamManImage);
title('Original Image');
subplot(1,3,2);
imshow(ENCRYPTEDimage);
title('Encrypted Image (DES)');
subplot(1,3,3);
imshow(DECRYPTEDimage);
title('Decrypted Image (DES)');
%putting it into results folder
saveas(gcf, fullfile('results', 'des_image_results.png'));
%individual views
imwrite(ENCRYPTEDimage, fullfile('results', 'des_encrypted_image.png'));
imwrite(DECRYPTEDimage, fullfile('results', 'des_decrypted_image.png'));

%%Question 1.3
%Part i)
%The required keys and IV
AESkey = uint8('1234567890abcdef');
AESiv  = uint8('abcdef1234567890');

%Now using the Reference_AES script (altered from that given in webcampus)
%to encrypt the image in aes, we use same stream from 1.1-ii)
IMAGE_ENCRYPTION_AES = Refererence_AES(CamManImage_BYTESTREAM, AESkey, AESiv, 'encrypt');

%Part ii)
%Decrypting the previous stream
IMAGE_DECRYPTION_AES = Refererence_AES(IMAGE_ENCRYPTION_AES, AESkey, AESiv, 'decrypt');

%Part iii)
%Making the encrypted stream the right size and then back into a matrix for
%display
OnlyOriginalByteCTAES = IMAGE_ENCRYPTION_AES(1:numel(CamManImage));
EncryptedImage_AES = reshape(OnlyOriginalByteCTAES, OrigSizee);
%Making decrypted stream into matrix for display
DecryptedImage_AES = reshape(IMAGE_DECRYPTION_AES, OrigSizee);

%Again showing side by side comparisons in one figure
figure;
subplot(1,3,1);
imshow(CamManImage);
title('Original Image');
subplot(1,3,2);
imshow(EncryptedImage_AES);
title('Encrypted Image (AES)');
subplot(1,3,3);
imshow(DecryptedImage_AES);
title('Decrypted Image (AES)');
%Putting into results folder
saveas(gcf, fullfile('results', 'aes_image_results.png'));
%Individual saves
imwrite(EncryptedImage_AES, fullfile('results', 'aes_encrypted_image.png'));
imwrite(DecryptedImage_AES, fullfile('results', 'aes_decrypted_image.png'));

%%%Question 2 for Exam 2
%%Question 2.1
%Part i and ii)
%Note we had to first convert the downloaded .m4a file to .wav in another script
%Reading speech.wav and extracting the info needed
[AudioSamples, SamplingRate] = audioread('speech.wav');

%Saving the size of the audio matrix for reconstruction later
AudSize = size(AudioSamples);

%Part iii)
%to make the audio into bytestream we have to make sure thr double values
%are saved for use as byters in the line below (also safeguard for mono vs
%stereo inputs
IAJALOC_BYTESTREAM = typecast(AudioSamples(:), 'uint8');
%Make one vector/stream
IAJALOC_BYTESTREAM = IAJALOC_BYTESTREAM(:);

%Plot for Report
OrigAudioPlot = (0:size(AudioSamples,1)-1) / SamplingRate;
figure;
plot(OrigAudioPlot, AudioSamples(:,1));
title('Original Audio Waveform');
xlabel('Time (s)');
ylabel('Amp');
grid on;
%saving figure in results folder
saveas(gcf, fullfile('results', 'original_audio_waveform.png'));

%%Question 2.2
%Part i)
%Same key from previous question
ourDESkey = uint8('8bytekey');

%Encrypting the audio stream with the reference_des script
EncryptedIAJALOCstream = Reference_DES(IAJALOC_BYTESTREAM, ourDESkey, 'encrypt');

%Output for byte level audio data (Encrypted)
fid = fopen(fullfile('results', 'EncryptedIAJALOCstream.bin'), 'w');
fwrite(fid, EncryptedIAJALOCstream, 'uint8');
fclose(fid);

%Part ii)
%Decrypting the encrypted stream with reference_des script
DecryptedIAJALOCstream = Reference_DES(EncryptedIAJALOCstream, ourDESkey, 'decrypt');

%Part iii)
%Byte stream back into double for recovery
DES_BytetoDouble = typecast(DecryptedIAJALOCstream, 'double');

%Return to original audio matrix size
RecoveringAudioDES = reshape(DES_BytetoDouble, AudSize);

%Making the recovered audio file for submission
audiowrite(fullfile('results', 'des_recovered.wav'), RecoveringAudioDES, SamplingRate);

%More plots for report
figure;
subplot(2,1,1);
plot(OrigAudioPlot, AudioSamples(:,1));
title('Original Audio Waveform');
xlabel('Time (s)');
ylabel('Amp');
grid on;
subplot(2,1,2);
plot(OrigAudioPlot, RecoveringAudioDES(:,1));
title('DES Recovered Waveform');
xlabel('Time (s)');
ylabel('Amp');
grid on;
%Saving into results folder
saveas(gcf, fullfile('results', 'des_audio_results.png'));

%%Question 2.3
%Part i)
%Same keys for AES as before
AESkey = uint8('1234567890abcdef');
AESiv  = uint8('abcdef1234567890');

%Encrypting in AES using reference_aes script
EncryptedIAKALOCstream_AES = Refererence_AES(IAJALOC_BYTESTREAM, AESkey, AESiv, 'encrypt');

%saving byte level data
fid = fopen(fullfile('results', 'EncryptedIAKALOCstream_AES.bin'), 'w');
fwrite(fid, EncryptedIAKALOCstream_AES, 'uint8');
fclose(fid);

%Part ii)
%Decrypting the encrypted stream 
DecryptedIAKALOCstream_AES = Refererence_AES(EncryptedIAKALOCstream_AES, AESkey, AESiv, 'decrypt');

%Part iii)
%Converting from bytes back to doubles
AES_BytetoDouble = typecast(DecryptedIAKALOCstream_AES, 'double');

%Matching the original audio matrix size
RecoveringAESAudio = reshape(AES_BytetoDouble, AudSize);

%Reconstructing the audio and saving the recovered audio
audiowrite(fullfile('results', 'aes_recovered.wav'), RecoveringAESAudio, SamplingRate);


%Plots for report
figure;
subplot(2,1,1);
plot(OrigAudioPlot, AudioSamples(:,1));
title('Original Audio Waveform');
xlabel('Time(s)');
ylabel('Amp');
grid on;
subplot(2,1,2);
plot(OrigAudioPlot, RecoveringAESAudio(:,1));
title('AES Recovered Waveform');
xlabel('Time (s)');
ylabel('Amp');
grid on;
%Saving th results
saveas(gcf, fullfile('results', 'aes_audio_results.png'));