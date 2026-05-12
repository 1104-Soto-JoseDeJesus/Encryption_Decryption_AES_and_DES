%Jose De Jesus Soto
%Script to facilitate the use of the provided AES/DES filess
% Converts hex string back into uint8 bytes.
function bytes = ConvToBytes(hexstr)
hexstr = char(hexstr);                       
hex_pairs = reshape(hexstr, 2, []).';    
bytes = uint8(hex2dec(hex_pairs));         
bytes = bytes(:);                         
end