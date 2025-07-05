# Chat App

A simple Ruby on Rails chat application built with Hotwire and TailwindCSS.

## 🚀 Features

- Real-time chat using Hotwire (Turbo + Stimulus)
- TailwindCSS for styling
- PostgreSQL database
- Development/test environment only

---

## 📦 Requirements

- Ruby 3.4.4
- Rails 7
- Node.js (any modern version)
- Yarn
- PostgreSQL (locally installed and running)
- Bundler

---

## 🛠️ Setup Instructions

### 1. Clone the repository

```bash
git clone https://github.com/hakkajoe/chat_app.git
cd chat_app
2. Install Ruby gems
bash
Copy
Edit
bundle install
3. Install JavaScript dependencies
bash
Copy
Edit
yarn install
4. Set up the database
Make sure PostgreSQL is running locally, then run:

bash
Copy
Edit
rails db:setup
This creates the database, runs migrations, and loads seeds (if any).

5. Run the app locally
bash
Copy
Edit
bin/dev
This will start the Rails server (and asset watchers). The app will be available at:

arduino
Copy
Edit
http://localhost:3000