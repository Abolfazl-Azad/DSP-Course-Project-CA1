function Fthr = imageCompress(F, Thr)
Fthr = F;
mask = abs(F) < Thr;
Fthr(mask) = 0;
end