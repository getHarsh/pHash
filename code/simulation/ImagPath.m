function path = ImagPath(randomNum, datasetDir)
    if nargin < 2
        datasetDir = getenv('PHASH_DATASET_DIR');
    end
    if isempty(datasetDir)
        error('Set PHASH_DATASET_DIR or pass datasetDir to ImagPath.');
    end
    b='ILSVRC2015_test_';
    % image name
    c='.jpeg';  
    % format
    path = fullfile(datasetDir, strcat(b, sprintf('%08d',randomNum), c));
    % str of the complete path
