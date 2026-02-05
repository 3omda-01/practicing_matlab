clear; close all; clc;

%% 1) Signal 5, 20, 50 Hz + FFT
Fs = 500;          
T  = 1/Fs;
D  = 2;         
t  = 0:T:D-T;
x = sin(2*pi*5*t) + sin(2*pi*20*t) + sin(2*pi*50*t);
N = length(x);
X = fft(x);
f = (0:N-1)*(Fs/N);
P = abs(X)/N;          
figure;
subplot(2,1,1);
plot(t,x); xlim([0 1]);
title('Signal 5, 20, 50 Hz'); xlabel('t (s)'); ylabel('x(t)');
subplot(2,1,2);
stem(f(1:N/2), P(1:N/2),'filled');
xlim([0 100]);
title('Spectre (FFT)'); xlabel('f (Hz)'); ylabel('|X(f)|');
%% 2) Filtre passe-bas fc = 25 Hz 
fc  = 25;
Wn  = fc/(Fs/2);
b   = fir1(40, Wn, 'low');     
y   = filtfilt(b,1,x);         
Y = fft(y);
Py = abs(Y)/N;
figure;
subplot(2,1,1);
plot(t,x,'b'); hold on; plot(t,y,'r');
xlim([0 1]);
title('Avant / après filtrage'); xlabel('t (s)');
legend('Avant','Après');
subplot(2,1,2);
stem(f(1:N/2), P(1:N/2),'b','filled'); hold on;
stem(f(1:N/2), Py(1:N/2),'r','filled');
xlim([0 100]);
title('Spectres avant / après'); xlabel('f (Hz)');
legend('Avant','Après');
% 3) Analyse et interprétation
 % Domaine temporel
 % Avant filtrage :
 % - x(t) contient 5 Hz, 20 Hz et 50 Hz.
 %   - La composante 50 Hz provoque des oscillations rapides superposées
 %    à une enveloppe plus lente.
 % 
 % Après filtrage passe-bas (fc = 25 Hz) :
 %  - y(t) est plus lisse : la composante 50 Hz (au-dessus de 25 Hz)
 %     est fortement atténuée.
 %   - Le signal ressemble surtout à la somme des composantes 5 Hz et 20 Hz.
 % 
 % Domaine fréquentiel 
 % Spectre de x(t) :
 %   - Trois pics principaux autour de 5 Hz, 20 Hz et 50 Hz
 %     correspondant aux trois sinusoïdes du signal.
 % 
 % Spectre de y(t) :
 %   - Les pics à 5 Hz et 20 Hz restent présents (faible atténuation).
 %   - Le pic à 50 Hz est fortement réduit car le filtre coupe au-delà de 25 Hz.
 % 
 % Lien avec des applications réelles 
 %   - Un filtre passe-bas de ce type sert à éliminer des hautes fréquences
 %     indésirables (bruit, parasites) dans les mesures de capteurs,
 %     signaux biomédicaux, etc.
 %   - Il améliore la qualité des données en conservant les variations lentes
 %     utiles et en réduisant le bruit haute fréquence.
