function CosS=cosSimilarity(hashMatrix,hashMatrix2)
            hashMatrix=double(hashMatrix(:));           % Type Casting the hashMatrix
            hashMatrix2=double(hashMatrix2(:));
            DP=dot(hashMatrix,hashMatrix2);             % Dot Product of the two matrix  
            hashMatrixNorm=norm(hashMatrix);
            hashMatrix2Norm=norm(hashMatrix2);          % Euclidean norm of hashMatrix
            MAG=hashMatrixNorm*hashMatrix2Norm;
            CosS=(DP/MAG);                              %Calculating the Cosine Similarity