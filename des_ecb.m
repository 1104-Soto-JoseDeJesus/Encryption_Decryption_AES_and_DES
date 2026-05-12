function output_bytes = des_ecb(input_bytes, key, mode)
% DES_ECB - Encrypt or decrypt byte stream using DES (ECB mode)
%
% INPUTS:
%   input_bytes : uint8 vector (data)
%   key         : uint8 8-byte key
%   mode        : 'encrypt' or 'decrypt'
%
% OUTPUT:
%   output_bytes : uint8 vector

    %% Check key
    if length(key) ~= 8
        error('DES key must be 8 bytes.');
    end

    blockSize = 8;

    %% Create DES cipher
    cipher = des(key);

    %% ENCRYPTION
    if strcmp(mode, 'encrypt')

        % Padding (PKCS5)
        padLen = blockSize - mod(length(input_bytes), blockSize);
        padded_data = [input_bytes; uint8(padLen * ones(padLen,1))];

        output_bytes = zeros(size(padded_data), 'uint8');

        for i = 1:blockSize:length(padded_data)
            block = padded_data(i:i+blockSize-1);
            output_bytes(i:i+blockSize-1) = cipher.encrypt(block);
        end

    %% DECRYPTION
    elseif strcmp(mode, 'decrypt')

        if mod(length(input_bytes), blockSize) ~= 0
            error('Encrypted data length must be multiple of 8.');
        end

        temp = zeros(size(input_bytes), 'uint8');

        for i = 1:blockSize:length(input_bytes)
            block = input_bytes(i:i+blockSize-1);
            temp(i:i+blockSize-1) = cipher.decrypt(block);
        end

        % Remove padding
        padLen = temp(end);
        output_bytes = temp(1:end-padLen);

    else
        error('Mode must be "encrypt" or "decrypt".');
    end
end