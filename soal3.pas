//  Nama: Angello Ad Harvel Sitorus
//  NIM: 261401053

program Soal3;

uses crt;

var
    nama: string;
    tugas, uas: real;

function HitungNilaiAkhir(tugas,  uas: real):real;
begin
    HitungNilaiAkhir := (0.4 * tugas) + (0.6 * uas);
end;

procedure CekKelulusan(nama:  string; nilai:  real);
begin
    if (nilai >=  65) then writeln(nama, ' dinyatakan LULUS.')
    else writeln(nama, ' dinyatakan TIDAK LULUS.');
end;


begin
    clrscr;
    write('Nama: '); readln(nama);
    write('Nilai Tugas: '); readln(tugas);
    write('Nilai UAS: '); readln(uas);
    CekKelulusan(nama, HitungNilaiAkhir(tugas, uas));
end.