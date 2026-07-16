/**SAS version of code for Github course**/

/*Part I working alone*/

/*This is a .sas file, used for writing code in SAS.*/
/*Text enclosed within the slash-asterisk and asterisk-slash are comments that SAS will ignore.*/


/*First, import the data from a .csv file into a SAS data file*/
/*You could do this using the file menu (but beware, some text variables may get cut off) or, better,
using the following code--but to use this code you'll have to fill in the file path*/

/* Jenner bundle note: the original PROC IMPORT reads
   "YourFilePathHere\data\Life-expectancy-by-state-long.csv". This bundle inlines
   a same-shaped sample of that file (rows taken straight from the repo's own
   data/Life-expectancy-by-state-long.csv) via DATALINES so the script is
   self-contained, since the Jenner runner sends script text only, no sibling
   files. Every downstream statement is unchanged from the author's script. */
data WORK.LE_DATA;
	infile datalines dlm=',';
	length state $20 stabbrs $2 sex $6 Census_Region $10 Census_Division $20 race $6;
	input state $ stabbrs $ year sex $ Census_Region $ Census_Division $ LE race $;
	datalines;
California,CA,1969,Female,West,Pacific,71.10310647,black
California,CA,1971,Female,West,Pacific,71.77241331,black
California,CA,1973,Female,West,Pacific,72.32209002,black
California,CA,1975,Female,West,Pacific,73.11947934,black
California,CA,1977,Female,West,Pacific,73.72797768,black
California,CA,1979,Female,West,Pacific,73.96876302,black
California,CA,1981,Female,West,Pacific,74.0394218,black
California,CA,1983,Female,West,Pacific,74.221032,black
California,CA,1985,Female,West,Pacific,74.19714598,black
California,CA,1987,Female,West,Pacific,73.90033274,black
California,CA,1989,Female,West,Pacific,73.90156964,black
California,CA,1991,Female,West,Pacific,74.54225137,black
California,CA,1993,Female,West,Pacific,74.66835475,black
California,CA,1995,Female,West,Pacific,74.99748704,black
California,CA,1997,Female,West,Pacific,75.43224764,black
California,CA,1999,Female,West,Pacific,75.65830827,black
California,CA,2001,Female,West,Pacific,76.1289706,black
California,CA,2003,Female,West,Pacific,76.41567602,black
California,CA,2005,Female,West,Pacific,76.94012872,black
California,CA,2007,Female,West,Pacific,77.52958555,black
California,CA,2009,Female,West,Pacific,78.49702067,black
California,CA,2011,Female,West,Pacific,79.05075371,black
California,CA,2013,Female,West,Pacific,79.50595175,black
Texas,TX,1969,Male,South,West South Central,67.63560971,white
Texas,TX,1990,Male,South,West South Central,72.17487102,white
Texas,TX,2013,Male,South,West South Central,76.57018187,white
New York,NY,1969,Female,Northeast,Mid-Atlantic,74.77177206,white
New York,NY,1990,Female,Northeast,Mid-Atlantic,79.11267865,white
New York,NY,2013,Female,Northeast,Mid-Atlantic,82.94503551,white
;
run;

/*Run a regression model with time coded using a linear term*/

proc reg data=le_data;
	model le = year;
	where state="California" and race="black" and sex="Female";
	run;
	quit;
/*Examine the output. The fit plot shows the observed data and the fitted line.*/

/*In order to save the fit plot, use ods commands below and then repeat the proc reg*/
ods listing gpath=".";
ods graphics / imagename="ca-black-women-LE" imagefmt=png;
proc reg data=le_data  plots(only)=fitplot; /*We just want to save one of the plots it can make: the fit plot*/
	model le = year;
	where state="California" and race="black" and sex="Female";
	run;
	quit;
ods listing close;

/*Note that numbers and/or underscores might get appended to the image file name if you run the code more than once.*/
