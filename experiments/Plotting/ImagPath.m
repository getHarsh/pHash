function path = ImagPath(imageNum)
    a='/home/akshit/Pictures/ILSVRC2015_DET_test_new/ILSVRC2015/Data/DET/test/';% path of the data set
    b='ILSVRC2015_test_';% image name
    c='.JPEG';  % format  
    %%disp(imageNum);
    path =strcat(a, b,sprintf('%08d',imageNum),c); % str of the complete path