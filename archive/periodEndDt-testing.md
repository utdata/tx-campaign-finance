---
title: "periodEndDt-testing"
---

I was saving this for a bit in case we need to remember our fixing of election cycles, but we can probalby delete this the next time we see and open it.


## start delete?

> crit: Diego ... Why are we using `election_cycles_old` here? Should we instead be testing with `election_cycles`? It affects rows greatly if changed to not `_old`. What is the difference between those two files?

> Diego: As of right now, I believe I did this to see how the number of rows at the end changes compared to when I join with `election_cycles` as opposed to `election_cycles_old`.

```{r}
#| label: joining-election_cycles-to-cover

cover_w_election_cycles <- cover |> left_join(
  election_cycles_old,
  join_by(
    periodStartDt >= cycle_start,
    periodEndDt <= cycle_end
  ) 
) 

cover |> nrow()
cover_w_election_cycles |> nrow()

cover_post2016 <- cover_w_election_cycles |>
  relocate(any_of(c("election_cycle", "cycle_start", "cycle_end")), .after = periodEndDt) |>
  filter(is.na(election_cycle) == T) |> # changed to true to figure out why some post2016 files are taken out
  filter(year(periodStartDt) >= 2016) 

# cover_post2016 |> glimpse()
cover_post2016 |> nrow()
```

> crit: I'm adding a section header here because it needs some explanation of what we are doing, and perhaps moification of how we do it.

> crit: Please add a text explanation of what you are doing here (as I'm not really sure). Are we trying to fill missing end dates or change a bunch of them?

> Diego: 

> crit: I'm editing destination object name to not overwrite the `cover` object.
> Diego: I support this. 

## end delete
