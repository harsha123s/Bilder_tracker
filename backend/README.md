# BuildWise Backend (FastAPI + Supabase)

## Quick start

```bash
cd backend
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload
```

## Day 1 milestone

- Supabase migration lives in `../supabase/migrations/202603270001_init_buildwise.sql`
- `POST /expenses` returns HTTP 200 with the parsed payload
