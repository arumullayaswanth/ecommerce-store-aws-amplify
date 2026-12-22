AWS Amplify Gen 2 and Gen 3 have very different pricing models. **Gen 3 offers a free Basic plan that includes PostgreSQL, authentication, and hosting.**

## **1. Amplify Gen 2 vs Gen 3 pricing**

![Amplify Gen 2 vs Gen 3 pricing](images/Amplify%20Gen%202%20vs%20Gen%203%20pricing.png)

## **2. Gen 3 pricing plans**

![Gen 3 pricing plans](images/Gen%203%20pricing%20plans.png)

| | Basic | Pro | Pro Plus |
|---|---|---|---|
| Monthly price | $0 | $20 | $45 |
| Apps | Up to 25 | Up to 50 | Up to 100 |
| Environments per app | Up to 2 | Up to 5 | Up to 10 |
| Backends | Up to 2 | Up to 10 | Up to 20 |
| Hosting compute | 5 vCPU-hours, 400 GB-hours memory | 100 vCPU-hours, 1,000 GB-hours memory | 150 vCPU-hours, 1,500 GB-hours memory |
| Backend compute | 100 BCU-hours per backend | 300 BCU-hours, pooled | 600 BCU-hours |
| Database storage | 1 GB per backend | 10 GB, pooled | 20 GB |
| Data transfer | 100 GB | 1 TB | 50 TB |
| CDN requests | 1 million | 1 million | 10 million |
| Point-in-time recovery | None | 7 days | 14 days |

- Overage rates (Pro plans, optional, off by default):     
- compute memory $0.016 per GB-hour, 
- active CPU $0.12 per vCPU-hour, 
- backend capacity $0.10 per BCU-hour, 
- database storage $0.125 per GB-month.

A BCU (Backend Capacity Unit) is about 2 GiB of memory with matching CPU. The backend sleeps after 5 minutes with no traffic and uses 0 BCUs while asleep.

Source: [AWS Amplify pricing](https://aws.amazon.com/amplify/pricing/).



## **3. What happens when you exceed the free plan?**

- Database compute allowance exceeded → backend pauses.
- Database storage exceeded → backend pauses.
- Hosting compute exceeded → compute pauses.
- Data transfer or CDN request limits exceeded → content delivery pauses.
- You won't receive an Amplify Basic-plan overage bill.



Official pricing: [AWS Amplify Pricing](https://aws.amazon.com/amplify/pricing/?utm_source=chatgpt.com).