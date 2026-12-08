//  Nama: Angello Ad Harvel Sitorus
//  NIM: 261401053

program Soal5;

uses crt;

var
    a, b, c, bil, k, n: integer;

procedure TampilMenu;
begin
    writeln('Selamat datang di pilihan random ^_^');
    writeln('Silahkan pilih opsi yang ingin kamu lakukan!');
    writeln('(1) Hitung Faktorial N!');
    writeln('(2) Cek Bilangan Ganjil/Genap');
    writeln('(3) Hitung Rata-Rata 3 Nilai');
    writeln('(4) Keluar');
end;

procedure jeda;
begin
    writeln('Tekan sembarang tombol untuk keluar...'); readkey;
end;

function Faktorial(n: integer): longint;
begin
    if ((n = 0) or (n = 1)) then Faktorial := 1
    else Faktorial := n * Faktorial(n - 1);
end;

function CekGanjilGenap(bil: integer):string;
begin
    if (bil mod 2 = 0) then CekGanjilGenap := ' adalah Bilangan Genap'
    else CekGanjilGenap := ' adalah Bilangan Ganjil';
end;

function HitungRataRata(a, b, c: integer):real;
begin
    HitungRataRata := (a + b + c) / 3;
end;

begin
    repeat
        clrscr;
        TampilMenu;
        write('Tentukan Pilihanmu (1-4) : '); readln(k);
        if ((k < 1) or (k > 4)) then writeln('Owh...pilihan kamu tidak valid. Pilih angka 1-4!'); 
        case k of
            1 : 
            begin
                clrscr;
                write('Masukkan Bilangan Bulat (>= 0): '); readln(n);
                if n < 0 then writeln('Faktorial tidak terdefinisi untuk bilangan negatif.')
                else writeln(n, '! = ', Faktorial(n));
            end;
            2 :
            begin
                clrscr;
                write('Masukkan Sebuah Bilangan : '); readln(bil);
                writeln(bil, CekGanjilGenap(bil));
            end;
            3 :
            begin
                clrscr;
                write('Input angka 1 : '); readln(a);
                write('Input angka 2 : '); readln(b);
                write('Input angka 3 : '); readln(c);
                writeln('Rata-Rata Ketiganya: ', HitungRataRata(a, b, c):0:2);
            end;
            4 : writeln('Terima Kasih ya ^_^');
        end;
        jeda;
    until (k = 4);
end.