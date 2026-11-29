
import { initializeApp, getApps, getApp } from "firebase/app";
import { getAuth } from "firebase/auth";
import { getFirestore } from "firebase/firestore";
import { getDatabase } from "firebase/database";

// Firebase project: insad-3ef18 (Auth, Firestore, Realtime Database — everything, including the books library)
const firebaseConfig = {
  apiKey: "AIzaSyBeGO-rqsN4hJrszQFyqtRq-PjoOokddyo",
  authDomain: "insad-3ef18.firebaseapp.com",
  projectId: "insad-3ef18",
  storageBucket: "insad-3ef18.firebasestorage.app",
  messagingSenderId: "656071629546",
  appId: "1:656071629546:web:2016d7f98f7bcfbc085593",
  measurementId: "G-D41RHL67P7"
};

const app = getApps().length === 0 ? initializeApp(firebaseConfig) : getApp();

// Export main instances for general use (Auth, Main Database, Realtime DB)
export const auth = getAuth(app);
export const db = getFirestore(app);
export const rtdb = getDatabase(app);

// The books library now lives in the same project/database.
export const booksDb = db;


