# ecommerce-store on AWS Amplify Gen 3

A React and Redux e-commerce store hosted on AWS Amplify Gen 3, with an Amplify-managed PostgreSQL database and email and password sign-in.

| Environment | URL |
|---|---|
| production | https://ecommerce-store-3lh0kn.amplify.app |
| preview | https://preview-f64p--ecommerce-store-3lh0kn.amplify.app |

## Architecture

![Production architecture](images/architecture.webp)

- **Hosting:** Amplify serves the static React build (`frontend/build`) over HTTPS through its CDN, behind the managed firewall (AWS WAF and Shield Standard).
- **Backend:** the browser calls the Amplify backend directly with `@aws-amplifygen3/backend-client-js`: `/auth` for sign-up and sign-in, `/rest` (Data API) for products.
- **Database:** Aurora PostgreSQL, managed by Amplify. `public.products` holds the catalog (read-only, row level security on). `auth.user` holds customer accounts.
- **Deploy:** `aws amplifygen3 deploy -e production` uploads the code, applies `migrations/*.sql`, runs `npm ci` and `npm run build` on Amplify's build servers, and publishes the site.
- **Preview** has its own database and users.

# Step-by-step guide

## Step 1. Check the tools and sign in

```bash
node -v
aws --version
aws login
aws sts get-caller-identity
```

`node -v` must be 22.12 or later. `aws sts get-caller-identity` must print your account ID. If it fails, run `aws login` again.

## Step 2. Know the project files

| File | Why |
|---|---|
| `amplify.jsonc` | App name, build settings, backend and sign-in |
| `migrations/` | The `products` table and the 35 products |
| `frontend/.npmrc` | `legacy-peer-deps=true`, needed by `npm ci` |
| `frontend/scripts/with-backend-env.js` | Passes the backend URL and key to the React build |
| `frontend/src/backend.js` | The backend client |
| `frontend/package.json`, `frontend/package-lock.json` | Dependencies |

Never commit `.secrets/`, `amplify.local.json` or `.amplify/`. They are in `.gitignore`.

## Step 3. Develop locally

Run the whole app on your computer, with a local PostgreSQL database, sign-in, and Data API. You don't need an AWS account, and it costs nothing. Docker or Finch must be running.

```bash
npm install
aws amplifygen3 local run
aws amplifygen3 local stop
aws amplifygen3 local destroy
aws amplifygen3 app list
```

`local run` applies the migrations and starts the app at `http://localhost:3000`, the origin that the local backend trusts in `amplify.jsonc`. Local users and tasks stay on your computer. Without Docker or Finch, deploy to preview instead and test there.

To check that each user sees only their own tasks, run `npm run test:rls` while the local backend runs.



## Step 4. Deploy to preview

```bash
aws amplifygen3 deploy
```

Wait for `Deployment succeeded!`, then open the URL on the `Visit:` line. The first deploy after a delete can stay at `Queued...` while the database is created.

## Step 5. Deploy to production

```bash
aws amplifygen3 deploy -e production
```

Wait for `Deployment succeeded!`, then open the URL on the `Visit:` line.

## Step 6. Check it

```bash
aws amplifygen3 app get --app ecommerce-store
aws amplifygen3 migration list --env preview
aws amplifygen3 migration list --env production
```

The backend status should be `READY`, and the migration `20261222080536_create_products` should show as applied. Open the site, go to Shop, then Hats, and check the products appear.

## Step 7. Deploy again after code changes

```bash
aws amplifygen3 deploy
aws amplifygen3 deploy -e production
```

## Step 8. Roll back a deployment (if needed)

AWS Amplify supports instant rollbacks. To roll back to the previous deployment, run:

```bash
aws amplifygen3 rollback --env production
```

To confirm the rollback, run `aws amplifygen3 deployment get --env production`. The `Deployment id` line shows the deployment that serves your site.

A rollback switches the website only. The database keeps every migration that was applied.

For more detail, see [Promote a deployment](https://docs.aws.amazon.com/amplify/latest/userguide/deploy-your-app-promote.html).


## Step 9. (Only for a clean start) Delete the old apps

This permanently deletes both environments, both databases and all user accounts.

```bash
aws amplifygen3 app list
aws amplifygen3 app delete --app ecommerce-store --yes
aws amplifygen3 app delete --app ecommerce-store-aws-amplify --yes
aws amplifygen3 app list
```

`ecommerce-store-aws-amplify` is an extra, empty app created by mistake. Delete it even if you keep `ecommerce-store`.



## Command reference

| Command | Description |
| --- | --- |
| `aws amplifygen3 create --name my-app` | Create an app and write `amplify.jsonc` |
| `aws amplifygen3 deploy` | Deploy your app to the `preview` environment |
| `aws amplifygen3 deploy --env production` | Deploy your app to the `production` environment |
| `aws amplifygen3 app list` | List your apps |
| `aws amplifygen3 app get --app my-app` | Show details for an app |
| `aws amplifygen3 env list` | List an app’s environments |
| `aws amplifygen3 env create --name staging` | Create an environment |
| `aws amplifygen3 integration list` | List your integrations |
| `aws amplifygen3 var set KEY value` | Set an environment variable |
| `aws amplifygen3 domain add www.example.com --env production` | Add a custom domain to an environment |
| `aws amplifygen3 logs get` | Get your app’s runtime logs |
