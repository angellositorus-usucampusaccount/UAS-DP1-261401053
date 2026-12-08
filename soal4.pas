//  Nama: Angello Ad Harvel Sitorus
//  NIM: 261401053

program Soal4;

uses crt;

Type 
    TMahasiswa = record
        nim: string[10];
        nama: string[25];
        tugas,  uas, nilaiAkhir: real;
    end;

var
    i, n: integer;
    data : array[1..30] of TMahasiswa;

procedure CekKelulusan;
begin
    writeln('=== SIAPA YANG LULUS? ===');
    for i := 1 to n do 
    begin
        if (data[i].nilaiAkhir >= 65) then writeln(data[i].nama, ': dinyatakan LULUS ^-^')
        else writeln(data[i].nama, ': dinyatakan TIDAK LULUS *-*' );
    end;
end;

begin
    clrscr;
    repeat
        write('Jumlah Mahasiswa : '); readln(n);
        if ((n < 1) or (n > 30)) then writeln('Input Tidak Valid!');
    until ((n >= 1) and (n <= 30));
    writeln;

    for i := 1 to n do
    begin
        write('NIM Mahasiswa ', i, ': '); readln(data[i].nim);
        write('Nama Mahasiswa ', i, ': '); readln(data[i].nama);
        write('Nilai Tugas Mahasiswa ', i, ': '); readln(data[i].tugas);
        write('Nilai UAS Mahasiswa ', i, ': '); readln(data[i].uas);
        data[i].nilaiAkhir := (0.4 * data[i].tugas) + (0.6 * data[i].uas);
        writeln('Nilai Akhir Mahasiswa ', i, ' adalah ', data[i].nilaiAkhir:0:2);
        writeln;
    end;

    CekKelulusan;
end.