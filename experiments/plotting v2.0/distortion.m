function image = distortion(image, distort) 
if(distort < 90)
    %disp('Hello');
    tform = maketform('affine',[1 0 0; double(distort/100) 1 0; 0 0 1]);%skewing the image according to the skewness variable
    image = imtransform(image,tform);
    %image = preprocess(image);%preprocessing the image to get back the symmetric image
else
    disp(whos('distort'))
     image = imrotate(image, distort);
end