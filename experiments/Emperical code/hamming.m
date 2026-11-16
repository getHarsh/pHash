function hammingDist=hamming(hashMatrix,hashMatrixM,hashSize)                        %Required Variables hash matrix and modified hash matrix and hash size
    hammingDist= num2str(hashMatrix(:)');                                            %Converting the 2D matrix to 1D matrix 
    hammingDistM = num2str(hashMatrixM(:)');
    hammingDist =double(sum(hammingDist~=hammingDistM))/(double(hashSize*hashSize)); %finding the Hamming Distance

