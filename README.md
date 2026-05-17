# News Stav Backend

Backend for news.stav.gr: aggregator, credibility pipeline, and scheduler.

## Features
- **RSS News Aggregator**: Fetches and deduplicates news from multiple RSS feeds.
- **Credibility Pipeline**: Integrates with NewsGuard/AI endpoints to score article reliability.
- **Scheduler**: Periodically updates news data.
- **Admin APIs**: Endpoints for managing sources and settings.
- **Brief Generation**: Generates AI summaries of the latest news.

## Setup

1. **Clone the repo**:
   ```bash
   git clone https://github.com/clodb00t/news-stav-backend.git
   cd news-stav-backend
   ```

2. **Install dependencies**:
   ```bash
   npm install
   ```

3. **Environment Variables**:
   Create a `.env` file (see `.env.example`):
   - `PORT`: Port to run the server on (default: 3000)
   - `ADMIN_TOKEN`: Secret token for admin API access.
   - `NEWSGUARD_AI_ENDPOINT`: URL for the credibility scoring service.
   - `DEEPL_KEY`: Optional key for translations.

4. **Run the server**:
   ```bash
   npm start
   ```

## API Endpoints

- `GET /api/news`: Returns the latest news brief.
- `GET /api/admin/sources`: (Admin only) Get RSS sources.
- `POST /api/admin/sources`: (Admin only) Update RSS sources.
- `GET /api/admin/settings`: (Admin only) Get application settings.
- `POST /api/admin/settings`: (Admin only) Update application settings.

## License
MIT
