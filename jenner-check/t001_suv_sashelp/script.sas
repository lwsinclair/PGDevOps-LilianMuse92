/* Filtrowanie danych: SUV do 55000 ze zbioru sashelp.cars */
data suv_upto_55000;
	set sashelp.cars;
	where type = "SUV" and msrp <= 55000;
run;

proc print data=suv_upto_55000;
	var Make Model Type MSRP;
run;
