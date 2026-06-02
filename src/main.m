% MATLAB Araç Sayma ve Takip Sistemi - Ana Kod
clear; clc; close all;

% 1. Dosya Yolları ve Ayarlar
videoPath = '../data/trafik.mp4'; % Video dosyanın yolu
videoReader = VideoReader(videoPath);
detector = vision.ForegroundDetector('NumTrainingFrames', 50, 'InitialVariance', 30*30);

% Sonuçları kaydetmek için Video Writer
vWriter = VideoWriter('../results/cikti_video.mp4', 'MPEG-4');
open(vWriter);

% 2. İşleme Döngüsü
carID = 0;
totalCount = 0;

while hasFrame(videoReader)
    frame = readFrame(videoReader);

    % Ön işleme fonksiyonunu çağır
    [mask, detector] = preProcessing(frame, detector);

    % Tespit fonksiyonunu çağır
    [bboxes, currentCount] = detection(mask);

    % Ekrana Çizdirme
    % Araçların etrafına kare çiz
    outFrame = insertShape(frame, 'Rectangle', bboxes, 'Color', 'green', 'LineWidth', 3);

    % Bilgi metinlerini ekle
    infoText = sprintf('Anlik Arac: %d', currentCount);
    outFrame = insertText(outFrame, [20 20], infoText, 'FontSize', 18, 'BoxColor', 'yellow');

    % Sonucu göster ve kaydet
    imshow(outFrame);
    writeVideo(vWriter, outFrame);

    pause(0.01); % Görselleştirme hızı için
end

release(detector);
close(vWriter);
disp('İşlem tamamlandı. Sonuçlar /results klasörüne kaydedildi.');