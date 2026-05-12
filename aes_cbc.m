function [output_bytes] = aes_cbc(input_bytes, key, IV, mode)
% AES_CBC - Encrypt or decrypt byte stream using AES (CBC mode)
%
% INPUTS:
%   input_bytes : uint8 vector
%   key         : uint8 (16, 24, or 32 bytes for AES-128/192/256)
%   IV          : uint8 16-byte initialization vector
%   mode        : 'encrypt' or 'decrypt'
%
% OUTPUT:
%   output_bytes : uint8 vector
%
% NOTE:
%   - Uses AES CBC mode
%   - Handles padding for encryption
%   - Removes padding for decryption

    %% Check key length
    if ~(length(key) == 16 || length(key) == 24 || length(key) == 32)
        error('AES key must be 16, 24, or 32 bytes.');
    end

    %% Check IV length
    if length(IV) ~= 16
        error('IV must be 16 bytes for AES.');
    end

    blockSize = 16;

    %% Create AES cipher
    cipher = aes(key, 'CBC', IV);

    %% Encryption
    if strcmp(mode, 'encrypt')

        % Padding (PKCS7)
        padLen = blockSize - mod(length(input_bytes), blockSize);
        padded_data = [input_bytes; uint8(padLen * ones(padLen,1))];

        output_bytes = zeros(size(padded_data), 'uint8');

        % CBC encryption
        prev_block = IV(:);

        for i = 1:blockSize:length(padded_data)
            block = padded_data(i:i+blockSize-1);

            % XOR with previous ciphertext (or IV)
            block = bitxor(block, prev_block);

            enc_block = cipher.encrypt(block);
            output_bytes(i:i+blockSize-1) = enc_block;

            prev_block = enc_block;
        end

    %% Decryption
    elseif strcmp(mode, 'decrypt')

        if mod(length(input_bytes), blockSize) ~= 0
            error('Encrypted data length must be multiple of 16 bytes.');
        end

        temp = zeros(size(input_bytes), 'uint8');
        prev_block = IV(:);

        for i = 1:blockSize:length(input_bytes)
            block = input_bytes(i:i+blockSize-1);

            dec_block = cipher.decrypt(block);

            % XOR with previous ciphertext (or IV)
            temp(i:i+blockSize-1) = bitxor(dec_block, prev_block);

            prev_block = block;
        end

        % Remove padding
        padLen = temp(end);
        output_bytes = temp(1:end-padLen);

    else
        error('Mode must be "encrypt" or "decrypt".');
    end
end