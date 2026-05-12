%Jose De Jesus Soto
%%Midway step to faciliate using the provided DES and AES references
% Converts uint8 bytes into hex string.
function hexstr = ConvToHEX(bytes)
bytes = uint8(bytes(:));    
hex_pairs = dec2hex(bytes, 2);       
hexstr = lower(reshape(hex_pairs.', 1, []));
end