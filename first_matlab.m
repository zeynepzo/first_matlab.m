clc; clear;

disp('*** MATLAB Çok Fonksiyonlu Hesap Makinesi ***');

while true
    disp(' ');
    disp('1 - Toplama');
    disp('2 - Çıkarma');
    disp('3 - Çarpma');
    disp('4 - Bölme');
    disp('5 - Üs Alma');
    disp('6 - Karekök Alma');
    disp('7 - Sin, Cos, Tan');
    disp('0 - Çıkış');
    
    secim = input('İşlem numaranızı giriniz: ');
    
    if secim == 0
        disp('Programdan çıkılıyor...');
        break;
    elseif secim >= 1 && secim <= 5
        a = input('Birinci sayıyı giriniz: ');
        b = input('İkinci sayıyı giriniz: ');
    elseif secim == 6 || secim == 7
        a = input('Sayıyı giriniz: ');
    else
        disp('Hatalı seçim!');
        continue;
    end
    
    switch secim
        case 1
            sonuc = a + b;
            fprintf('Sonuç: %.2f\n', sonuc);
        case 2
            sonuc = a - b;
            fprintf('Sonuç: %.2f\n', sonuc);
        case 3
            sonuc = a * b;
            fprintf('Sonuç: %.2f\n', sonuc);
        case 4
            if b == 0
                disp('Hata: Sıfıra bölme yapılamaz!');
            else
                sonuc = a / b;
                fprintf('Sonuç: %.2f\n', sonuc);
            end
        case 5
            sonuc = a ^ b;
            fprintf('Sonuç: %.2f\n', sonuc);
        case 6
            if a < 0
                disp('Hata: Negatif sayının karekökü alınamaz!');
            else
                sonuc = sqrt(a);
                fprintf('Sonuç: %.2f\n', sonuc);
            end
        case 7
            fprintf('sin(%.2f) = %.4f\n', a, sin(a));
            fprintf('cos(%.2f) = %.4f\n', a, cos(a));
            fprintf('tan(%.2f) = %.4f\n', a, tan(a));
        otherwise
            disp('Hatalı seçim!');
    end
end
