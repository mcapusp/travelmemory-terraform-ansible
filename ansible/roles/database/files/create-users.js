// Creates the MongoDB users. Safe to run many times.
// Usernames and passwords come from environment variables set by Ansible.
const env = process.env;
const conn = new Mongo("mongodb://127.0.0.1:27017");
const admin = conn.getDB("admin");

function login() {
  admin.auth(env.ADMIN_USER, env.ADMIN_PASSWORD);
}

// 1. Admin user. MongoDB lets us create the first user from localhost
//    without a login. After that, a login is always needed.
try {
  login();
} catch (error) {
  admin.createUser({
    user: env.ADMIN_USER,
    pwd: env.ADMIN_PASSWORD,
    roles: ["userAdminAnyDatabase"],
  });
  print("CREATED admin user");
  login();
}

// 2. Application user. It can only read and write its own database.
const appDb = conn.getDB(env.APP_DB);
if (appDb.getUser(env.APP_USER) === null) {
  appDb.createUser({
    user: env.APP_USER,
    pwd: env.APP_PASSWORD,
    roles: [{ role: "readWrite", db: env.APP_DB }],
  });
  print("CREATED application user");
}
