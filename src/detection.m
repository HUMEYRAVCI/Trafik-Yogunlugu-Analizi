function [bboxes, numCars] = detection(foregroundMask)
% Nesne analizi (Blob Analysis)
% Minimum 500 piksellik alanları araç kabul et
blobAnalyzer = vision.BlobAnalysis('BoundingBoxOutputPort', true, ...
    'AreaOutputPort', false, 'CentroidOutputPort', false, ...
    'MinimumBlobArea', 800);

bboxes = step(blobAnalyzer, foregroundMask);
numCars = size(bboxes, 1);
end