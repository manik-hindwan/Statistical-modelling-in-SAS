/* Code to use labels & titles */
data cars_update;
	set sashelp.cars;
	keep Make Model MSRP Invoice AvgMPG;
	AvgMPG=mean(MPG_Highway, MPG_City);
	by Make;
	label MSRP="Manufacturer Suggested Retail Price" 
		AvgMPG="Average Miles per Gallon" Invoice="Invoice Price";
run;

proc means data=cars_update min mean max;
	var MSRP Invoice;
run;

proc print data=cars_update label noobs;
	var Make Model MSRP Invoice AvgMPG;
run;
