* =============================================================================
* clean_data.do
* Loads Stata's built-in auto dataset, performs basic cleaning, and saves
* a cleaned copy to data/auto_clean.dta for use in the EDA notebook.
* =============================================================================
* -- 0. Working directory --
* cd "C:\Users\localuser\my_projects\demo_app"
* -- 1. Load raw data --
sysuse auto, clear
* -- 2. Inspect --
describe
summarize
list in 1/5
* -- 3. Clean --
duplicates drop
rename rep78 repair_record
drop if missing(repair_record)
label define origin 0 "Domestic" 1 "Foreign", replace
label values foreign origin
generate price_per_mpg = price / mpg
label variable price_per_mpg "Price / MPG (cost-efficiency proxy)"
* -- 4. Final check --
summarize
tabulate foreign
* -- 5. Save --
capture mkdir "data"
save "data/auto_clean.dta", replace
display as result _n "Done -- cleaned data saved to data/auto_clean.dta"