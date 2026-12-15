#/bin/sh
# simple awk script to convert NMR-star into a HSQC peak list in xeasy format
# assignments are written in comments
# Use: awk -f nmrstar2xeasy bmr4769.bmr > UBQ.peaks 
BEGIN{
i=1;}

{ 
if( $4 =="H" && $5 =="H"){ i=i+1; HN[i]=$6 }
if( $4 == "N" && $5 == "N"){ N[i]= $6 }
if( $4 =="H" && $5 =="H"){ label[i]=$2 }
if( $4 =="H" && $5 =="H"){ aa[i]=$3 }
}

END{
for(j=2;j<=i;j++){
	printf(" %3d  %7.3f  ",j, N[j]) 
	printf("%6.3f 1 U          1.000e+00  0.00e+00 e   0    0    0 0 \n", HN[j]) 
	print "#" label[j] " " aa[j]
	}
}
