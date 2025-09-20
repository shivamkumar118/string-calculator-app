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

## Screenshots

<img width="1852" height="1047" alt="image" src="https://github.com/user-attachments/assets/b1b12cf4-826c-4f47-a5c3-acfce91947a6" />
<img width="1852" height="1049" alt="image" src="https://github.com/user-attachments/assets/bf27f799-cb35-40ac-a172-1300de884532" />
<img width="1855" height="1049" alt="image" src="https://github.com/user-attachments/assets/132c4b8e-fd45-4008-bab7-7ece0ff065c9" />
<img width="1177" height="1015" alt="image" src="https://github.com/user-attachments/assets/849a796b-820d-4fd9-b7c2-d164422663b2" />



