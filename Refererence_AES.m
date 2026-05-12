%Jose De Jesus Soto
%Note: Adjusted this code from the class provided code
%%Provided reference file for AES Adjusted to use Out provided 
%%Aes zip files cipher and invcipher

function output_bytes = Refererence_AES(input_bytes, key, IV, mode)

input_bytes = uint8(input_bytes(:));
key = uint8(key(:));
IV = uint8(IV(:));
blockSize = 16;

%% Check key length
if ~(length(key) == 16 || length(key) == 24 || length(key) == 32)
    error('AES key must be 16, 24, or 32 bytes.');
end

% Check IV length
if length(IV) ~= 16
    error('IV must be 16 bytes for AES.');
end

%%Since I have to use the provided Cipher.m and 
%%InvCipher.m files they onky take HEX so we convert the key into HEX
KeyINHex = ConvToHEX(key);

%%Encryption
if strcmp(mode, 'encrypt')

    % Padding (PKCS7)
    padLen = blockSize - mod(length(input_bytes), blockSize);
    padded_data = [input_bytes; uint8(padLen * ones(padLen, 1))];

    output_bytes = zeros(size(padded_data), 'uint8');

    % CBC Encryption
    prev_block = IV(:);

    for i = 1:blockSize:length(padded_data)

        
        firstblock = padded_data(i:i+blockSize-1);
        secondblock = bitxor(firstblock, prev_block);

        %%Usingf the provided cipher file instead of object
        CipherINHex = Cipher(KeyINHex, ConvToHEX(secondblock));
        CipherBlock = ConvToBytes(CipherINHex);

        output_bytes(i:i+blockSize-1) = CipherBlock;

        %Update
        prev_block = CipherBlock;
    end

%%Decryption
elseif strcmp(mode, 'decrypt')
    if mod(length(input_bytes), blockSize) ~= 0
        error('Encrypted data length must be multiple of 16 bytes.');
    end

    temp = zeros(size(input_bytes), 'uint8');
    prev_block = IV;

    for i = 1:blockSize:length(input_bytes)
        CipherBlock = input_bytes(i:i+blockSize-1);

        %%Decryptiing using the invcipher file
        DECfromHEX = InvCipher(KeyINHex, ConvToHEX(CipherBlock));
        decrypted_block = ConvToBytes(DECfromHEX);
        
        %XOR
        firstblock = bitxor(decrypted_block, prev_block);
        temp(i:i+blockSize-1) = firstblock;

        %Update
        prev_block = CipherBlock;
    end

    % Remove padding
    padLen = double(temp(end));
    output_bytes = temp(1:end-padLen);
 else
    error('Mode must be "encrypt" or "decrypt".');
 end

end