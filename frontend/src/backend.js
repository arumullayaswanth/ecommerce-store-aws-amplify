import { createClient } from "@aws-amplifygen3/backend-client-js";

// Amplify sets AMPLIFY_BACKEND_URL and AMPLIFY_BACKEND_PUBLISHABLE_KEY for local
// runs and for every deployment. scripts/with-backend-env.js copies them to the
// REACT_APP_* names that Create React App puts into the browser bundle.
// Both values are safe in browser code: the key only grants anon or the
// signed-in user's role, and row level security protects the data.
let client;

export function backend() {
    if (!client) {
        client = createClient(
            process.env.REACT_APP_AMPLIFY_BACKEND_URL,
            process.env.REACT_APP_AMPLIFY_BACKEND_PUBLISHABLE_KEY
        );
    }
    return client;
}
