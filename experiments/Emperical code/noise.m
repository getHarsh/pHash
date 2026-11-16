function image = noise(image)

switch(randi(3))                                                   %Selecting any case randomly
    case 1
        image = imnoise(image, 'gaussian', (randi(100)/100));      %Adding Gaussian noise
    case 2
        image = imnoise(image, 'salt & pepper', (randi(100)/100)); %Adding Salt and pepper noise
    otherwise
        image = imnoise(image, 'gaussian', (randi(100)/100));       %Adding both the noise
        image = imnoise(image, 'salt & pepper', (randi(100)/100));
end