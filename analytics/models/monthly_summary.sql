with totals as(
    select month, sum(postings) total_posts_per_month
    from {{ref('jobs_per_month')}}
    group by month
),
remote_jobs as (
    select date_trunc('month',search_date) as month,
    count(*) as remote_jobs
    from {{ref('job_postings')}}
    where job_work_from_home
    group by month
)

select totals.month as month,
    totals.total_posts_per_month as total_posts, 
    remote_jobs.remote_jobs as remote_posts,
    round((remote_posts/total_posts)*100,2) as percentage_remote
from totals
join remote_jobs on totals.month=remote_jobs.month
order by percentage_remote desc
