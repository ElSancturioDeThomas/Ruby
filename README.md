# First Feeling

A small Rails app to manage **users** and their **food preferences**, with a full **audit trail** of every change. Built to give you a smooth, Ruby-first experience.

## What’s inside

- **Users** – Create, edit, and remove people (name + email).
- **Food preferences** – For each user, track things like diet, allergies, favorites, or dislikes (category, value, notes).
- **Audit trail** – Every create, update, and delete is logged with who did it and what changed.

Everything is wired with plain Rails: models, controllers, views, and a simple `Auditable` concern so the app stays easy to read and extend.

## Get started

**Ruby 3.3.6** (see `.ruby-version`).

```bash
# Install dependencies
bundle install

# Create and load the database
bin/rails db:prepare

# Run the app
bin/dev
```

Then open **http://localhost:3000**. You’ll land on the welcome page; use **“Manage users & food preferences”** or the **Users** link to start.

## First steps in the app

1. **Create a user** – Click “New user”, add a name (and optional email), save.
2. **Add food preferences** – Open the user, click “Add food preference”, and fill in e.g. category “Diet” and value “Vegetarian”.
3. **See the audit trail** – Click **Audit trail** in the nav to see every change with timestamps and stored before/after values.

No extra services are required: SQLite for data, and Rails’ built-in stack for cache, jobs, and cables.

## Run the test suite

```bash
bin/rails test
```

## Deploy

The app is set up for **Docker** and **Kamal**. See `Dockerfile` and `config/deploy.yml`. Set your servers and registry, then deploy with Kamal as usual.

---

*First Feeling – a friendly place to start with Ruby and Rails.*
