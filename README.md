# Texas Campaign Finance System

This is a project to explore the Texas Ethics Commission's [Campaign Finance Database](https://www.ethics.state.tx.us/search/cf/) by the UT Media Innovation Group.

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

Contributors include:

- Ella Barnes
- Yasmin Garcia
- Aislyn Gaddis
- Isabella Zeff

Students are supervised by Christian McDonald, Associate Professor of Practice at UT-Austin's School of Journalism and Media.

## Analysis projects

- We looked into the cost of running for the Texas House of Representatives and Governor. For more information, see the [published notebooks](https://utdata.github.io/tx-campaign-finance/).

## File names and rendering

There is system of sorts in the naming of Quarto files. This helps us control rendering with configuration in the `_quarto.yml` file.

- In general, files that start with a number need to be run in that order. `01-` files should run before `02-` files.
- Files with `cfs-` in the name directly reference the campaign finance database that a user must download into `data-cfs`. These notebooks can be excluded from rendering if a user does not have that data. That said, the user may need some other file that was generated from that data.
- Files with `dp-` in the name pull from data in the `data-processed` folder. Since those files are not checked into git, the user may need to run other notebooks, including those that reference `data-cfs` to processes that data.
- Files with `pr-` are parameterized report files that generate multiple html pages. While the pr files themselves are excluded from rendering, there are post-render scripts in `_quarto.yml` that process these files and move them into `docs/`.
- Files with `x-` are excluded from rendering because they are experimental.

- supervised by Professor Christian McDonald
