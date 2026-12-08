//  Nama: Angello Ad Harvel Sitorus
//  NIM: 261401053

program Soal1;

uses crt;

var 
    n, i, j : integer;

begin
    clrscr;
    repeat
        write('Input Tinggi (1-20) : '); readln(n);
        if ((n < 1) or (n > 20)) then writeln('Range Angka Tidak Valid!');
    until ((n >= 1) and (n <= 20));

  for i := 1 to n do
  begin
    for j := 1 to i do
    begin
      if i mod 2 <> 0 then
        write('1 ')
      else
        write('0 ');
    end;
    writeln;
  end;
end.