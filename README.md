# pHash

pHash is a MATLAB research project begun in 2016 at DIT University to explore image similarity through perceptual hashes. It compares a compact representation of an image with versions changed by noise, resizing, skew and rotation. Harsh Joshi worked with Harsh Pandey and Akshit Singhal, advised by Sandeep Sharma; [CONTRIBUTORS.md](CONTRIBUTORS.md) keeps their attribution.

## How the experiment works

[`hashing.m`](code/simulation/hashing.m) takes a two-dimensional discrete cosine transform of a square grayscale image, keeps a low-frequency corner and sets each hash bit by comparing its coefficient with that corner's median. Hamming distance measures differing bits; cosine similarity compares the resulting vectors.

The later [`main.m`](code/simulation/main.m) explores nine image sizes, nineteen filter sizes and eleven Gaussian-noise settings. Each noisy image is compared on its own, with four skews and with two rotations: 9 × 19 × 11 × 7 = **13,167 conditions per image**. Its loop covers rows 6 through 406, or 401 images sampled from the ILSVRC2015 detection test set. It is intended to write Hamming and cosine tables to `data.xlsx`.

> [!IMPORTANT]
>
> **The saved code needs repairs before a fresh run.** The sweep reads an unset `flag`, and its sampling, transformations and labels need the checks below. The saved profiler reports cover individual image sweeps; they do not establish that the full multi-image run completed or that a detection threshold was validated.

## Find the sources

[`code/simulation`](code/simulation) holds the later sweep and its helper functions. [`experiments`](experiments/README.md) keeps the earlier comparison, one-image sweep, two plotting versions, seven profiler reports and saved figure in their original form. The reports show why string conversion and handling result arrays deserve attention alongside the hash calculation.

This README and the source files are the documentation. `docs/index.html` is a placeholder, and the former project-site address is obsolete.

## Prepare the inputs

The code uses MATLAB and Image Processing Toolbox functions; the historical plots also use Curve Fitting Toolbox and a GUIDE interface. A current MATLAB execution has not been verified. The ILSVRC images and plotting inputs `Data.mat`, `StdCosD`, `StdHamD` and `data.xlsx` are not included.

For the later sweep, set the dataset directory in MATLAB:

```matlab
setenv('PHASH_DATASET_DIR', '/path/to/ILSVRC2015/Data/DET/test');
path = ImagPath(1);
```

Run this from `code/simulation`, or add that directory to MATLAB's path. `ImagPath(1, datasetDir)` accepts an explicit directory instead. It constructs names such as `ILSVRC2015_test_00000001.jpeg`; check the extension's case against the actual files. Keep the historical versions off the same MATLAB path because they reuse function names. Their original dataset paths remain in the saved sources.

## Known issues

For a reconstruction, resolve these in a separate working version and keep its inputs, random seed and results together:

- Both sweep versions pass `flag` to `writeData` before assigning it. Later noisy-only comparisons can inherit the rotation flag, while distortion labels share one row. Initialise and reset the flag for each comparison, then verify the labels.
- `cropping.m` resizes rather than crops. Successive size settings resize the already resized image, so the comparisons do not start independently from the same source. The later `preprocess.m` also measures RGB dimensions before grayscale conversion; check the intended square size.
- The third argument to [`imnoise`](https://www.mathworks.com/help/images/ref/imnoise.html) for Gaussian noise is its mean. The sweep varies that argument, rather than supplying a variance; the saved labels should be interpreted accordingly.
- Image selection and noise generation are unseeded. The loop's comment says 400 images, while its bounds select 401. Record the actual images and settings used.
- The historical `optimized Code/main.m` processes only one image and misspells its second spreadsheet call as `xlxwrite`. The later simulation has the correctly spelled call.
- The first plotting version swaps the size and filter lookup. The second corrects that lookup but visits eighteen of nineteen filter settings. Both versions use different column offsets for Hamming and cosine standard deviations; the missing data must be checked before interpreting either plot.

The profiler timings include profiling overhead and lack enough run context for controlled performance comparisons. The saved figure has not been fully interpreted. These records support reconstruction of the experiment, while matching accuracy and false-positive performance remain unestablished.

## Licence

The software and documentation are under the [MIT licence](LICENSE.md), with the contributors' notice intact. MATLAB and the external image dataset retain their own terms.
