function B = Cholesky1(A)
    B = triu(chol(A)');         end
