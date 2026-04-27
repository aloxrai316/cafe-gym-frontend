# FitBite - Cafe & Gym QR Ordering System

A QR-based cafe ordering system with a separate admin dashboard. Customers scan a single common QR code, select their table, and order — no login required.

## Quick Setup

```bash
# 1. Unzip and open in VS Code
unzip cafe-gym-website.zip
cd cafe-gym-website

# 2. Start backend (needs MongoDB running)
cd backend
npm install
node seeds/seed.js    # Seeds demo data
npm run dev           # Runs on :5000

# 3. Start frontend (new terminal)
cd frontend
npm install
npm start             # Runs on :3000
```

## Demo Login

| Role | Email | Password |
|------|-------|----------|
| Admin | admin@cafegym.com | admin123 |

## Features

### Customer Side (No Login Required)
- Scan single common QR code → opens menu in browser
- Select table number from 1-15
- Browse menu by category: **Food Items**, **Beverages**, **Coffee**, **Liquors**
- Add items to cart (max 20 per item)
- Place order linked to table
- Call waiter for assistance
- Submit food & service ratings
- Track order status

### Menu Items (Pre-seeded)
- **Food Items:** Momo, Chowmein, Fried Rice, Pizza, Burger
- **Beverages:** Coke, Dew, Fanta
- **Coffee:** Espresso, Americano, Latte, Cappuccino, Flat White, Mocha, Macchiato
- **Liquors:** Draft Beer, Whiskey, Vodka, Rum, Wine

### Admin Dashboard (Login Required)
- Daily sales calculation
- Daily customer count
- Total orders tracking
- Real-time incoming orders with table numbers (e.g., "Table 5 ordered: Momo, Coke")
- Waiter call management
- Menu item availability toggle (In Stock / Out of Stock)
- Customer reviews
- QR code generator for printing

## API Endpoints

### Public (No Auth)
- `GET /api/menu` - Get all menu items
- `POST /api/orders/guest` - Place guest order
- `GET /api/orders/table/:tableNumber` - Get orders by table
- `POST /api/waiter/call` - Call waiter
- `POST /api/reviews` - Submit review

### Admin (Auth Required)
- `POST /api/auth/login` - Admin login
- `GET /api/admin/dashboard` - Dashboard data
- `GET /api/admin/reports/sales` - Sales report
- `PATCH /api/orders/:id/status` - Update order status
- `GET /api/waiter/active` - Active waiter calls
- `PATCH /api/waiter/:id/resolve` - Resolve waiter call
- `PATCH /api/menu/:id/toggle` - Toggle item availability

## Tech Stack
- **Frontend:** React 18, React Router 6, react-icons, react-toastify, react-qr-code
- **Backend:** Node.js, Express, MongoDB, Mongoose, JWT, bcryptjs
- **Architecture:** REST API, Mobile-first responsive design

## Deployment to Public Host

To deploy this application to a public server, follow these steps:

### 1. Set up MongoDB Database
- Create a free account on [MongoDB Atlas](https://www.mongodb.com/atlas)
- Create a new cluster and database
- Get the connection string (e.g., `mongodb+srv://username:password@cluster.mongodb.net/cafe-gym`)

### 2. Deploy Backend to Heroku
- Create a free account on [Heroku](https://www.heroku.com)
- Install Heroku CLI: `npm install -g heroku`
- Login: `heroku login`
- In the backend directory:
  ```bash
  heroku create your-app-name-backend
  heroku config:set MONGODB_URI=your_mongodb_connection_string
  heroku config:set JWT_SECRET=your_jwt_secret
  heroku config:set CLIENT_URL=https://your-frontend-url.netlify.app
  git init
  git add .
  git commit -m "Initial commit"
  git push heroku main
  ```
- Your backend will be live at `https://your-app-name-backend.herokuapp.com`

### 3. Deploy Frontend to Netlify
- Create a free account on [Netlify](https://www.netlify.com)
- Build the frontend: `cd frontend && npm run build`
- Drag and drop the `build` folder to Netlify dashboard
- Set environment variable: `REACT_APP_API_URL=https://your-app-name-backend.herokuapp.com/api`
- Your frontend will be live at `https://your-app-name.netlify.app`

### 4. Permanent Deployment Using Docker
This repo now includes a `Dockerfile` for deploying the full stack together.
- Build locally:
  ```bash
  docker build -t cafe-gym-website .
  ```
- Run locally:
  ```bash
  docker run -p 5000:5000 \
    -e MONGODB_URI="your-mongodb-uri" \
    -e JWT_SECRET="your_jwt_secret" \
    -e CLIENT_URL="https://your-public-url" \
    cafe-gym-website
  ```
- Deploy to a Docker-friendly host like Render, Railway, Fly.io, or any cloud provider that supports containers.
- The backend will serve the React app from `frontend/build` and expose the API on `/api`.

### 5. Update CORS (if needed)
- In Heroku, ensure `CLIENT_URL` is set to your Netlify URL
- If you encounter CORS issues, you can temporarily set `CLIENT_URL=*` for testing

### Notes
- Free tiers have limitations (e.g., Heroku sleeps after inactivity)
- For production, consider paid plans for better performance
- Make sure to update any hardcoded localhost URLs in the code
