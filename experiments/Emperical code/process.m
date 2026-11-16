function [image_1, image_2, imsize] = process(image_1, image_2, size1, size2)

if(size1<=size2)                                                   %Comparing the size of the image
    image_1 = imresize(image_1, [size1, size1]);                   %Resizing the image
    image_2 = imresize(image_2, [size1, size1]);
    imsize = size1;
else
    image_1 = imresize(image_1, [size2, size2]);
    image_2 = imresize(image_2, [size2, size2]);
    imsize = size2;

end

    


