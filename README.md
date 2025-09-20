# String Calculator

A simple full-stack application that implements the String Calculator Kata with Ruby on Rails API and Vue.js frontend.

## What it does

- Takes a string of numbers and calculates their sum
- Supports different delimiters (comma, newline, custom)
- Handles negative numbers with error messages
- Clean, responsive web interface

## Quick Start

### Backend (Rails API)
```bash
cd backend
bundle install
rails db:create
rails server -p 3000
```

### Frontend (Vue.js)
```bash
cd frontend
npm install
npm run dev
```

Visit `http://localhost:8080` to use the app.

## Examples

- `"1,2,3"` → `6`
- `"1\n2,3"` → `6` 
- `"//;\n1;2;3"` → `6`
- `"1,-2,3"` → Error: "negative numbers not allowed -2"

## Tech Stack

- **Backend**: Ruby on Rails, PostgreSQL
- **Frontend**: Vue.js, Vite
- **Testing**: RSpec