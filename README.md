# Texas Campaign Finance System

This is a project to explore the Texas Ethics Commission's [Campaign Finance Database](https://www.ethics.state.tx.us/search/cf/)
by the UT Media Innovation Group. The goal was to look at how much more expensive its gotten to
run for a seat in the Texas House of Representatives over the past decade. 

Overall, much more money is spent by candidates running for a seat in the Texas House of Representatives
today than in 2012, but that story gets a lot more fuzzy when looking at individual districts, or even
when looking at Republican vs Democratic spending. 

Our biggest issue was knowing who was running for office in a given cycle, since the position a candidate
is seeking isn't included in the online data. We used [Ballotpedia](https://ballotpedia.org/Main_Page) to
make a [spreadsheet](https://docs.google.com/spreadsheets/d/1OGF_ISZmDh9vmFRSCeyXEmBudCSnsvheBU2AsHxKXs0/edit?usp=sharing)
of all the candidates running for the Texas House of Representatives from 2012 to 2024, which we then used
to filter the campaign finance data to only include those candidates.

This process can be seen in 02-cover-filter.qmd, and the analysis of the data and our visualizations
can be seen in 03-analysis.qmd. 

We made overall charts and template charts for each district that are created within their own GitHub pages. 

We also tested our concept first by looking at campaign finance reports for Texas governor instead from 2012
to 2024 since that was significantly less data to look at. This analysis can be seen in 02-governor-analysis.qmd

You can follow the steps in the 01-cleaning.qmd file to download the data and clean the latest data.

Helpful things:

- [CSV Record Layout Definition of Database Records](https://www.ethics.state.tx.us/data/search/cf/CFS-ReadMe.txt)
- [Explanation of Codes used in Database Records](https://www.ethics.state.tx.us/data/search/cf/CFS-Codes.txt)

Contributors:

- Ella Barnes
- Yasmin Garcia
- Aislyn Gaddis
- Isabella Zeff
- supervised by Professor Christian McDonald
