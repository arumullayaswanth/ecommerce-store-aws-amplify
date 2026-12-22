// Usage: node scripts/with-backend-env.js <command> [args...]
// Copies the backend URL and publishable key Amplify provides to the names
// Create React App exposes to the browser, then runs the command.
const { spawn } = require("child_process");

const env = { ...process.env };
env.REACT_APP_AMPLIFY_BACKEND_URL = process.env.AMPLIFY_BACKEND_URL || "";
env.REACT_APP_AMPLIFY_BACKEND_PUBLISHABLE_KEY =
    process.env.AMPLIFY_BACKEND_PUBLISHABLE_KEY || "";

const [cmd, ...args] = process.argv.slice(2);
const child = spawn(cmd, args, { stdio: "inherit", env, shell: true });
child.on("exit", (code) => process.exit(code === null ? 1 : code));
