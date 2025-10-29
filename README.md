# Student Feedback App

A full-stack web application for collecting and managing student course feedback. Built with React (frontend) and Node.js + Express (backend), using Supabase as the database.

## Features

- **Submit Feedback**: Students can submit course feedback with ratings (1-5)
- **View Feedback**: Display all submitted feedback in a clean, organized manner
- **Dashboard**: Overview of feedback statistics and recent submissions
- **Delete Feedback**: Remove feedback entries (bonus feature)
- **Form Validation**: Client-side validation with error messages
- **Professional UI**: Bootstrap-styled interface with responsive design

## Tech Stack

### Backend
- Node.js
- Express.js
- Supabase (PostgreSQL)
- CORS enabled
- Environment variables for configuration

### Frontend
- React
- React Router for navigation
- Axios for API calls
- Bootstrap for styling
- Responsive design

## Project Structure

```
student-feedback-app/
├── backend/
│   ├── routes/
│   │   └── feedback.js
│   ├── .env
│   ├── create_table.sql
│   ├── package.json
│   └── server.js
├── frontend/
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   │   ├── Dashboard.js
│   │   │   ├── FeedbackForm.js
│   │   │   ├── FeedbackList.js
│   │   │   └── Footer.js
│   │   ├── App.css
│   │   ├── App.js
│   │   └── index.js
│   └── package.json
├── TODO.md
└── README.md
```

## Setup Instructions

### Prerequisites
- Node.js (v14 or higher)
- npm or yarn
- Supabase account

### 1. Supabase Setup
1. Create a new project at [supabase.com](https://supabase.com)
2. Go to Settings > API to get your project URL and anon key
3. Go to SQL Editor and run the script from `backend/create_table.sql` to create the feedback table

### 2. Backend Setup
1. Navigate to the backend directory:
   ```bash
   cd backend
   ```
2. Install dependencies:
   ```bash
   npm install
   ```
3. Update `.env` file with your Supabase credentials:
   ```
   SUPABASE_URL=your_supabase_project_url_here
   SUPABASE_ANON_KEY=your_supabase_anon_key_here
   PORT=5000
   ```
4. Start the backend server:
   ```bash
   npm start
   ```
   The server will run on http://localhost:5000

### 3. Frontend Setup
1. Navigate to the frontend directory:
   ```bash
   cd frontend
   ```
2. Install dependencies:
   ```bash
   npm install
   ```
3. Start the React development server:
   ```bash
   npm start
   ```
   The app will open at http://localhost:3000

## API Endpoints

### POST /api/feedback
Submit new feedback
- Body: `{ studentName, courseCode, comments, rating }`

### GET /api/feedback
Retrieve all feedback

### DELETE /api/feedback/:id
Delete feedback by ID

## Usage

1. **Dashboard**: View overall statistics and recent feedback
2. **Submit Feedback**: Fill out the form to add new feedback
3. **View Feedback**: Browse all submitted feedback with ratings

## Development

- Backend runs on port 5000
- Frontend runs on port 3000
- Make sure both servers are running for full functionality

## Deployment

1. Build the frontend:
   ```bash
   cd frontend
   npm run build
   ```
2. Deploy backend to your preferred hosting service
3. Deploy frontend build files to static hosting

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is for educational purposes.
