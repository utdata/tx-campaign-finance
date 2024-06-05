# Questions & Answers

## Questions for Ethics commisison

- is there someone who can walk me through this database?
    - For more assistance with searching campaign finance reports please call Technical Support at 512-463-5800 Monday through Friday, 8:00AM - 5:00PM Central Time.
- I want to make sure I take into account spending by a pack specifically for a candidate. How can I ensure this? How do these expenditures work with cand.csv, expend.csv and cover.csv.
- I want to make sure I handle cover_ss.csv and cover_t.csv correctly.
- Are records in the `cands` file reflected in the `cover` "total_expend_amount" file?
- Do non-monetary contributions (services, etc) reflected in cover records?

## Things learned from Matt and Leila

Matt Zdun and Leila Darwiche of the Houston Chronicle were very generous with their time to help me understand concepts around the database.

Some interesting learnings from them:

- Leila noted the `info_only_flag` which is applied to a report after a correction is filed. We have to filter where this flag is Y so we don't double-count anything.
- The cover data has the total contributions and expenditures for that report, so they have to be summed together. The cash on hand and loans are as of that report, so they should NOT be summed.
- We have to watch out for SPACs, where a candidate (usually a senator) creates a special purpose political action committee to run their campaign. There is a file spac.csv that describes these relationships.
- There is nothing in these files to indicate the candidate party or hometown. ballotpedia might be a source for this.
- There is a report type A1 which is money directly to a candidate. If we want to include services, we'll have to figure that out.


