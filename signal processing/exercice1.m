clear; close all; clc;
%% 1) Signal sinusoïdal 10 Hz, échantillonnages 200 Hz et 30 Hz
A  = 1;     
f0 = 10;     
T  = 1;    
Fe_ref = 5000;
t_ref  = 0:1/Fe_ref:T;
x_ref  = A*sin(2*pi*f0*t_ref);
Fe1 = 200;
t1  = 0:1/Fe1:T;
x1  = A*sin(2*pi*f0*t1);
Fe2 = 30;
t2  = 0:1/Fe2:T;
x2  = A*sin(2*pi*f0*t2);
figure;
subplot(2,1,1);
plot(t_ref,x_ref,'b'); hold on;
stem(t1,x1,'r','filled');
title('10 Hz échantillonné à 200 Hz'); xlabel('t (s)'); ylabel('x(t)');
subplot(2,1,2);
plot(t_ref,x_ref,'b'); hold on;
stem(t2,x2,'r','filled');
title('10 Hz échantillonné à 30 Hz'); xlabel('t (s)'); ylabel('x(t)');
%% 2) Aliasing 
k       = round(f0/Fe2);
f_alias = abs(f0 - k*Fe2);    
x_alias = A*sin(2*pi*f_alias*t2);
figure;
stem(t2,x2,'r','filled'); hold on;
plot(t2,x_alias,'k','LineWidth',1.2);
title('Aliasing pour Fe = 30 Hz'); xlabel('t (s)'); ylabel('x(t)');
legend('Échantillons 10 Hz','Sinus à f_{alias}');
%% 3) Approximation par séries de Fourier d''un signal triangulaire
T0    = 1;
f_tri = 1/T0;
t_fs  = linspace(0,2*T0,2000);
x_tri = sawtooth(2*pi*f_tri*t_fs,0.5);   
fourier_tri = @(t,N) (8/pi^2)* ...
    sum( ((-1).^(((1:2:(2*N-1))-1)/2) ./ ( (1:2:(2*N-1)).^2 ))' ...
         .* sin(2*pi*(1:2:(2*N-1))'*f_tri.*t) ); 
x_N1 = fourier_tri(t_fs,3);
x_N2 = fourier_tri(t_fs,5);
x_N3 = fourier_tri(t_fs,10);
figure;
subplot(4,1,1); plot(t_fs,x_tri,'k'); title('Triangle idéal');
subplot(4,1,2); plot(t_fs,x_N1,'b'); hold on; plot(t_fs,x_tri,'k--');
title('3 harmoniques');
subplot(4,1,3); plot(t_fs,x_N2,'r'); hold on; plot(t_fs,x_tri,'k--');
title('5 harmoniques');
subplot(4,1,4); plot(t_fs,x_N3,'m'); hold on; plot(t_fs,x_tri,'k--');
title('10 harmoniques');
xlabel('t (s)');
