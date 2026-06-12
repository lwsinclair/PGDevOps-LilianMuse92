/* Uzycie formatow i sortowanie danych */
/* Na podstawie PG1.sas — odpowiednik zbioru class_birthdate */

data class_birthdate;
	length Name $20 Sex $1;
	informat Birthdate date9.;
	format Birthdate ddmmyyd10.;
	input Name $ Sex $ Age Height Weight Birthdate;
	datalines;
Alfred    M 14 69.0 112.5 08JUN2007
Alice     F 13 56.5  84.0 15FEB2008
Barbara   F 13 65.3  98.0 22OCT2007
Carol     F 14 62.8 102.5 30MAR2007
Henry     M 14 63.5 102.5 11SEP2006
James     M 12 57.3  83.0 15DEC2008
Jane      F 12 59.8  84.5 05AUG2009
Janet     F 15 62.5 112.5 18JAN2006
Jeffrey   M 13 62.5  84.0 07NOV2007
John      M 12 59.0  99.5 28FEB2009
Joyce     F 11 51.3  50.5 10MAY2010
Judy      F 14 64.3  90.0 25JUL2007
Louise    F 12 56.3  77.0 09APR2009
Mary      F 15 66.5 112.0 03NOV2005
Philip    M 16 72.0 150.0 20JUN2004
Robert    M 12 64.8 128.0 17MAR2009
Ronald    M 15 67.0 133.0 14FEB2006
Thomas    M 11 57.5  85.0 30AUG2010
William   M 15 66.5 112.0 13SEP2005
;
run;

/* Filtrowanie po dacie urodzenia i usuniecie zmiennej age */
data class_bd;
	set class_birthdate;
	format Birthdate ddmmyyd10.;
	where Birthdate >= "01sep2005"d;
	drop age;
run;

/* Sortowanie rosnaco po dacie urodzenia */
proc sort data=class_bd out=class_bd_srt;
	by Birthdate;
run;

proc print data=class_bd_srt;
run;
