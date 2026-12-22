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

# Deploy from your terminal (Amplify Gen 3)

## 1. Check the tools and sign in

```
node -v
aws --version
aws login
aws sts get-caller-identity
```

`node -v` must be 22.12 or later. `aws sts get-caller-identity` must print your account ID. If it fails, run `aws login` again.

| File | Why |
|---|---|
| `amplify.jsonc` | App name, build settings, backend and sign-in |
| `migrations/` | The `products` table and the 35 products |
| `frontend/.npmrc` | `legacy-peer-deps=true`, needed by `npm ci` |
| `frontend/scripts/with-backend-env.js` | Passes the backend URL and key to the React build |
| `frontend/src/backend.js` | The backend client |
| `frontend/package.json`, `frontend/package-lock.json` | Dependencies |

Never commit `.secrets/`, `amplify.local.json` or `.amplify/`. They are in `.gitignore`.

## 3. (Optional) Check the build locally

Amplify runs the install and build on its own servers during deploy, so this step is only a check.

```
cd frontend
npm ci
npm run build
cd ..
```

It should end with "The build folder is ready to be deployed."

## 4. (Only for a clean start) Delete the old apps

This permanently deletes both environments, both databases and all user accounts.

```
aws amplifygen3 app list
aws amplifygen3 app delete --app ecommerce-store --yes
aws amplifygen3 app delete --app ecommerce-store-aws-amplify --yes
aws amplifygen3 app list
```

`ecommerce-store-aws-amplify` is an extra, empty app created by mistake. Delete it even if you keep `ecommerce-store`.

## 5. Deploy to preview

```
aws amplifygen3 deploy
```

Wait for `Deployment succeeded!`, then open the URL on the `Visit:` line. The first deploy after a delete can stay at `Queued...` while the database is created.

## 6. Deploy to production

```
aws amplifygen3 deploy -e production
```

Wait for `Deployment succeeded!`, then open the URL on the `Visit:` line.

## 7. Check it

```
aws amplifygen3 app get --app ecommerce-store
aws amplifygen3 migration list --env preview
aws amplifygen3 migration list --env production
```

The backend status should be `READY`, and the migration `20261222080536_create_products` should show as applied. Open the site, go to Shop, then Hats, and check the products appear.

## Deploy again after code changes

```
aws amplifygen3 deploy
aws amplifygen3 deploy -e production
```


| Command | Description | 
| --- | --- | 
|  `aws amplifygen3 create --name my-app`  | Create an app and write `amplify.jsonc`  | 
|  `aws amplifygen3 deploy`  | Deploy your app to the `preview` environment | 
|  `aws amplifygen3 deploy --env production`  | Deploy your app to the `production` environment | 
|  `aws amplifygen3 app list`  | List your apps | 
|  `aws amplifygen3 app get --app my-app`  | Show details for an app | 
|  `aws amplifygen3 env list`  | List an app’s environments | 
|  `aws amplifygen3 env create --name staging`  | Create an environment | 
|  `aws amplifygen3 integration list`  | List your integrations | 
|  `aws amplifygen3 var set KEY value`  | Set an environment variable | 
|  `aws amplifygen3 domain add www.example.com --env production`  | Add a custom domain to an environment | 
|  `aws amplifygen3 logs get`  | Get your app’s runtime logs | 
