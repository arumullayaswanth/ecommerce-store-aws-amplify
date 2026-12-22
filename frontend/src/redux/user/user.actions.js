import { UserActionTypes } from "./user.types";
import { backend } from "../../backend";

const toUser = (u) => ({ _id: u.id, name: u.name, email: u.email });

// Create an account. Signs the user in right away when no email verification is required.
export const registerUser = (user) => async (dispatch) => {
  const { data, error } = await backend().auth.signUp.email({
    email: user.email,
    password: user.password,
    name: user.name,
  });
  if (error) {
    alert(error.message || "Sign up failed");
    return;
  }
  if (data && data.session) {
    dispatch(setCurrentUser(toUser(data.session.user)));
  } else {
    alert("Account created. Check your email to verify it, then sign in.");
  }
};

// Login
export const loginUser = (user, history) => async (dispatch) => {
  const { data, error } = await backend().auth.signIn.email({
    email: user.email,
    password: user.password,
  });
  if (error) {
    alert(error.message || "Sign in failed");
    return;
  }
  const session = data && data.session;
  if (session) {
    dispatch(setCurrentUser(toUser(session.user)));
    history.push("/shop");
  }
};

// Restore the session on page load
export const loadCurrentUser = () => async (dispatch) => {
  const { data } = await backend().auth.getSession();
  const session = data && data.session;
  dispatch(setCurrentUser(session ? toUser(session.user) : null));
};

// set logged in user
export const setCurrentUser = (user) => {
  return {
    type: UserActionTypes.SET_CURRENT_USER,
    payload: user,
  };
};

// set logged out user
export const logoutUser = () => async (dispatch) => {
  await backend().auth.signOut();
  dispatch(setCurrentUser(null));
};
