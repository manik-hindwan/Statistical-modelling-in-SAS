*#####################################;
*#### STEP 1: Analysis of variance ###;
*#####################################;

proc glm data=predmod.housing_price PLOTS(MAXPOINTS=210000)=diagnostics;
	class ocean_proximity;
	model median_house_value=ocean_proximity;
	means ocean_proximity / hovtest=levene;
	format ocean_proximity $ocean_proximity.;
	title "ANOVA test with ocean_proximity as predictor";
	run;
	title;
quit;

proc sgplot data = predmod.housing_price;
	vline ocean_proximity / stat= mean
							response= median_house_value
							markers;
	format ocean_proximity $ocean_proximity.;

