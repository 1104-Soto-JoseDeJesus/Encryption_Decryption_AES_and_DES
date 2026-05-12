%Jose De Jesus Soto
%Note: Adjusted the provided reference code
%Adjusted to use the provided DES files from the DES.zip folder

function output_bytes = Reference_DES(input_bytes, key, mode)

input_bytes = uint8(input_bytes(:));
key = uint8(key(:));
blockSize = 8;

%%Check Key
if length(key) ~= 8
    error('DES key must be 8 bytes.');
end

%DES.m file expects us to use an 8x8 matrix so we do that her
KEY = ConvToDESform(key);

%ENCRYPTION
if strcmp(mode, 'encrypt')

    % Padding (PKCS5)
    padLen = blockSize - mod(length(input_bytes), blockSize);
    padded_data = [input_bytes; uint8(padLen * ones(padLen, 1))];

    %DES file gives it back in HEX
    DES_return_HEX = DES(padded_data, KEY, 'ENC');

    % Convert hex from cipher to uint8 bytes
    output_bytes = ConvToBytes(DES_return_HEX);

%%DECRYPTION
elseif strcmp(mode, 'decrypt')

    if mod(length(input_bytes), blockSize) ~= 0
        error('Encrypted data length must be multiple of 8.');
    end

    %Convert bytes to hexadecimal for DES.m file
    DES_return_HEX = ConvToHEX(input_bytes);

    %DES file decryption returns plain chars
    boringCHaracters = DES(DES_return_HEX, KEY, 'DEC');

    % Convert the characters back to uint8 bytes
    temp = uint8(boringCHaracters(:));

    %Remove padding
    padLen = double(temp(end));
    output_bytes = temp(1:end-padLen);

    else
        error('Mode must be "encrypt" or "decrypt".');
end

end