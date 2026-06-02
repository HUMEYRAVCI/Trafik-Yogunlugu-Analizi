function [foregroundMask, detector] = preProcessing(frame, detector)
% Görüntüyü gri tonlamaya çevir (işlem hızlandırmak için)
grayFrame = rgb2gray(frame);

% Arka plan çıkarma (Gaussian Mixture Models kullanarak)
foregroundMask = step(detector, grayFrame);

% Gürültü temizleme (Morfolojik işlemler)
% Küçük lekeleri siler, araçları belirginleştirir
foregroundMask = imopen(foregroundMask, strel('disk', 3));
foregroundMask = imclose(foregroundMask, strel('disk', 15));
foregroundMask = imfill(foregroundMask, 'holes');
end