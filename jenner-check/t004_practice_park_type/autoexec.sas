/* cap input rows for the captured run */
options obs=100 nodate;

/* the repo reads pg1 from a local SAS OnDemand path; here it is a scratch library */
libname pg1 ".";

/* small stand-in for pg1.np_summary with the Type codes the script branches on */
data pg1.np_summary;
	input Type $ ParkName :$20. Acres;
	datalines;
NM Aztec 27
NP Zion 147237
NPRE Denali 4740911
PRE Mojave 1549000
PRESERVE Katmai 3674529
NS Cape_Cod 43607
RVR Buffalo 94293
RIVERWAYS Ozark 80785
NP Acadia 49075
NM Muir_Woods 554
;
run;
