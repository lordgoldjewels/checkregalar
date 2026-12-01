-- The Turnover Salary (GAP) earnings endpoint returns a per-month status
-- ("pending" until the salary is actually credited, then "paid"), which the
-- scraper was dropping. Without it the admin UI assumed every salary row was
-- paid, overstating "Credited" and breaking the wallet reconciliation. Capture
-- it. Backfilled by the next scrape (it fetches every month each run).
alter table public.turnover_salary
  add column if not exists status text;
