select
    order_id,
    sum(amount) as total_amount
from {{ ref('stg_stripe__payments') }}
group by 1
having sum(amount) < 0  
-- in this test we make sure the amount is not negative(debit from company)
-- test works by checking if this query returns as row, if returns then it fails
-- In this particular example if any row is returned whose sum(amount) < 0 grouped by order_id, then test fails.
