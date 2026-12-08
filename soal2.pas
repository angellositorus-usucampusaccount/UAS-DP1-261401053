//  Nama: Angello Ad Harvel Sitorus
//  NIM: 261401053

program Soal2;

uses crt;

var
    i, n: integer;
    NilaiMahasiswa : array[1..50] of real;
    total, rata, max, min: real;

begin
    clrscr;
    repeat
        write('Jumlah Mahasiswa: '); readln(n);
        if ((n < 1) or (n > 50)) then writeln('Input Tidak Valid!');
    until ((n >= 1) and (n <= 50));

    total := 0;
    for i:= 1 to n do 
    begin
        repeat
            write('Input Nilai Mahasiswa ', i, ': '); readln(NilaiMahasiswa[i]);
            if ((NilaiMahasiswa[i] < 0) or (NilaiMahasiswa[i] > 100)) then writeln('Nilai Tidak Valid!');
        until ((NilaiMahasiswa[i] >= 0) and (NilaiMahasiswa[i] <= 100));
        total := total + NilaiMahasiswa[i];
    end;

    max := NilaiMahasiswa[1]; min :=  NilaiMahasiswa[1];
    for i := 2 to n do
    begin
        if NilaiMahasiswa[i] > max then max := NilaiMahasiswa[i];
        if NilaiMahasiswa[i] < min then min := NilaiMahasiswa[i];
    end;
    rata := total / n;
    writeln;
    writeln('Rata-rata : ', rata:0:2);
    writeln('Nilai Tertinggi : ', max:0:2);
    writeln('Nilai Terendah : ', min:0:2);
end.