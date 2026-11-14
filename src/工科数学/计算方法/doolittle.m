function [L,U] = doolittleLU(A)
   n = size(A,1);
   L = eye(n);
   U = zeros(n);
   for i = 1:n
       % Upper Triangular
       for k = i:n
           U(i,k) = A(i,k) - sum(L(i,1:i-1) .* U(1:i-1,k)');
       end
       % Lower Triangular
       for k = i+1:n
           L(k,i) = (A(k,i) - sum(L(k,1:i-1) .* U(1:i-1,i)')) / U(i,i);
       end
   end
end

A = [2, 1, 0, -1; 4, 5, 2, 1; -2, 2, 7, 4; 2, -2, 3, 9];
[L, U] = doolittleLU(A);

disp(L)

disp(U)