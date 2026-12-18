/* cap input rows for the captured run */
options obs=100;

libname projekt1 '.';
/* sample rows standing in for the BEEPS survey extract (beeps.sas7bdat) */
data projekt1.beeps;
  length a1 d2 a3 a6b b6b b7 b8 H1 H5 H6 k3bc e2b 8;
  do i=1 to 90;
    a1=choosen(mod(i,7)+1,59,72,76,77,79,90,300);
    a3=mod(i*3,5)+1;
    a6b=mod(i,3)+1;
    b6b=1950+mod(i*7,60);
    b7=mod(i*11,40)+5;
    b8=mod(i,2)+1;
    H1=mod(i*5,2)+1;
    H5=mod(i*3,2)+1;
    H6=mod(i*7,2)+1;
    k3bc=mod(i*13,50)+10;
    e2b=mod(i*17,45)+8;
    d2=1000*(5+mod(i*37,400))+250*a3+100*a6b+(b6b-1950)*30+mod(i*i,97);
    if mod(i,13)=0 then d2=-9;
    else if mod(i,29)=0 then d2=-8;
    if i=90 then d2=30000000;
    if i=45 then b6b=1900;
    output;
  end;
  drop i;
run;

