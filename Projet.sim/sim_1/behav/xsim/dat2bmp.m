data = load('Lena_filtre.dat');

w = 128;
h = 128;

d = mat2gray(bin2dec(num2str(data)));

d = [d; 0; 0; 0];

im = reshape(d, w, h)';

imwrite(im, 'output.bmp');
