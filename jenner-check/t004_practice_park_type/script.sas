/* Using If then else statements */
data park_type;
	set pg1.np_summary;
	*Add IF-THEN-ELSE statements;
	LENGTH Parktype $ 10;

	if Type="NM" then
		ParkType="Monument";
	else if Type="NP" then
		ParkType="Park";
	else if Type in("NPRE", "PRE", "PRESERVE") then
		ParkType="Preserve";
	else if Type="NS" then
		ParkType="Seashore";
	else if Type in("RVR", "RIVERWAYS") then
		ParkType="River";
run;

proc freq data=park_type;
	tables ParkType;
run;
