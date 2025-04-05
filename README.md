# Texas Campaign Finance System

This is a project to explore the Texas Ethics Commission's [Campaign Finance Database](https://www.ethics.state.tx.us/search/cf/) by the UT Media Innovation Group.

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

