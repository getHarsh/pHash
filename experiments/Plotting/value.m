function [imagePath ,ImageNum ,val, legendName] = value(filterSize_val, freqCrop_val, noise_val, distortion_val, ImageNumber, cosineFlag,stdFlag) 
column = 2;
row = 1;
load 'Data.mat'
if(cosineFlag)
    Data = CosineSimilarity;
    legendName = 'CosineSimilarity';
else
    Data = HammingDistance;
    legendName = 'HammingDistance';
end
while(column<13168)
    if(num2str(Data(row,column))==num2str(filterSize_val));
        row = row + 1;
        break;
    else
        column = column + 1463;
    end
end
temp = column;
while(column<temp + 1463)
    if(num2str(Data(row,column))==num2str(freqCrop_val))
        row = row+1;
        break;
    else
        column = column + 77;
    end
end
temp = column;
while(column < 77+temp)
    if(num2str(Data(row, column)) == num2str(noise_val))
        row = row + 1;
        break;
    else
        column = column + 7;
    end
end
temp = column;
while(column<9+temp)
    if((Data(row, column))== (distortion_val))
        row = row+1;
        break;
    else
        column = column + 1;
    end
end
if(stdFlag==1 && cosineFlag==1)
    val = StdCosD(1, column-1);
    legendName = 'CosineSimilarity(StD)';
elseif(stdFlag==1 && cosineFlag==0)
    val = StdHamD(1, column);
    legendName = 'HammingDistance(StD)';
else
    val = Data(row+ImageNumber, column);
end
ImageNum = Data(row + ImageNumber, 1);
imagePath = ImagPath(ImageNum);
