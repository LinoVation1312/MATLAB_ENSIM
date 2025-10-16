function B = Cholesky_lower(A)
    n = size(A, 1);
    L = zeros(n);
    for i = 1:n
        L(i, i) = sqrt(A(i, i) - sum(L(i, 1:i-1).^2));
        for j = i+1:n
            L(j, i) = (A(j, i) - L(j, 1:i-1) * L(i, 1:i-1)') / L(i, i);
        end
    end
    B = L;
end
