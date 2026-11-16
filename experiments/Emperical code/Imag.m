function Image = Imag()
    a='/home/akshit/Research_work/Akshit/ILSVRC2015_DET_test_new/ILSVRC2015/Data/DET/test/';% path of the data set
    b='ILSVRC2015_test_';                                                                   % image name
    c='.JPEG';                                                                              % format
    path = strcat(a, b, sprintf('%08d',randi(11142)),c);                                    % str of the complete path
    Image = imread(path);                                                                   % returning a random image