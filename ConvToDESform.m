%Jose De Jesus Soto
%%Midway step to faciliate using the provided DES and AES references
%Converts 8-byte ASCII DES key into the 8x8 binary key matrix
function KEY = ConvToDESform(key_bytes)
key_bytes = uint8(key_bytes(:));
if length(key_bytes) ~= 8
    error('DES must be 8 bytes.');
end
% Convert byte to 8 bits,
KEY = dec2bin(key_bytes, 8) - '0';
% For Odd parity
KEY(:,8) = mod(sum(KEY(:,1:7), 2) + 1, 2);
end