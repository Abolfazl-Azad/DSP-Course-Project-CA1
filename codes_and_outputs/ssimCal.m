function score = ssimCal(A, B)
A = double(A);
B = double(B);


muA = mean(A(:));
muB = mean(B(:));
varA = var(A(:));
varB = var(B(:));
covAB = mean((A(:)-muA).*(B(:)-muB));


C1 = (0.01*255)^2;
C2 = (0.03*255)^2;


score = ((2*muA*muB + C1)*(2*covAB + C2)) / ((muA^2 + muB^2 + C1)*(varA + varB + C2));
end