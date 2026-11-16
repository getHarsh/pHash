
image_1 = Imag();                                               %Calling a random image
[image_1, image_2, imsize] = randomOperation(image_1,randi(5)); %Performing random Operations on the image
freqCrop=20;                                                    %Coefficients 
filterSize = 54;
%% Algorithm %%
image_1 = cropping(image_1, imsize, freqCrop);                  %Cropping the image         
image_2 = cropping(image_2, imsize, freqCrop);                  
[hashMatrix_1, hashSize] = hashing(image_1 , filterSize);       %Finding the hash of the image
[hashMatrix_2, hashSize] = hashing(image_2 , filterSize);
hammingDistance = hamming(hashMatrix_1, hashMatrix_2, hashSize);%Finding the hamming distance
CosineSimilarity = cosSimilarity(hashMatrix_1, hashMatrix_2);   %Finding the cosine Similarity

disp(hammingDistance);                                          %Displaying the results
disp(CosineSimilarity);

