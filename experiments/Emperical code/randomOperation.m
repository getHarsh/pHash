function [image_1,image_2, imsize] = randomOperation(image_1, num)
[image_1, imsize] = preprocess(image_1);                                          %preprocessing the original Image

%% Modifying the original image or getting an entirely different image for Perceptual Hash
switch (num)
    case 1
        image_2 = skew(image_1, randi(100));                                      %Skewing the image
    case 2
        image_2 = noise(image_1);                                                 %Adding Noise to the image
    case 3
        image_2 = Imag();                                                         %Getting another random Image
        [image_2, imsize_2] = preprocess(image_2);
        [image_1, image_2, imsize] = process(image_1, image_2, imsize, imsize_2); %Processing the image_1 and image_2 to get the image of same size
    otherwise
        image_2 = noise(image_1);                                                 %Skewing and adding noise at the same time
        image_2 = skew(image_2, randi(100));
end
