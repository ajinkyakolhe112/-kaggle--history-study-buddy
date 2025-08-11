# Project Structure

This document outlines the organized structure of the History Study Buddy project.

## 📁 Directory Organization

### Root Level
```
history-study-buddy/
├── config/           # Configuration files
├── src/             # Source code
├── public/          # Static assets
├── scripts/         # Build and utility scripts
├── docs/            # Documentation
├── ai/              # AI model files
├── data/            # Dataset files
└── node_modules/    # Dependencies
```

### Configuration Files (`config/`)
- `tsconfig.json` - TypeScript configuration
- `tailwind.config.js` - Tailwind CSS configuration
- `postcss.config.js` - PostCSS configuration
- `next-env.d.ts` - Next.js TypeScript definitions

### Source Code (`src/`)
- `app/` - Next.js 15 app directory
- `components/` - Reusable React components
- `lib/` - Utility functions and helpers
- `types/` - TypeScript type definitions

### Documentation (`docs/`)
- `README.md` - Main project documentation
- `GEMINI.md` - Project goals and vision
- `PROJECT_SUBMISSION.md` - Kaggle competition submission
- `kaggle_competition_details.md` - Competition requirements

### AI Models (`ai/`)
- Fine-tuned Gemma 3n models
- Training scripts and notebooks
- Model evaluation results

### Data (`data/`)
- Synthetic datasets
- Training data
- Evaluation metrics

## 🛠️ Build Commands

```bash
# Development
npm run dev          # Start development server on port 3001

# Build and Production
npm run build        # Build for production
npm run start        # Start production server
npm run clean        # Clean build artifacts

# Code Quality
npm run lint         # Run ESLint
npm run type-check   # Run TypeScript type checking
```

## 🔧 Configuration

### TypeScript
- Configuration: `config/tsconfig.json`
- Path mapping: `@/*` → `src/*`, `@/config/*` → `config/*`

### Tailwind CSS
- Configuration: `config/tailwind.config.js`
- Content paths updated for new structure

### PostCSS
- Configuration: `config/postcss.config.js`
- References tailwind config from config directory

### Next.js
- Configuration: `next.config.js`
- References config files from config directory

## 📝 File Naming Conventions

- **Components**: PascalCase (e.g., `HistoryCard.tsx`)
- **Utilities**: camelCase (e.g., `formatDate.ts`)
- **Constants**: UPPER_SNAKE_CASE (e.g., `API_ENDPOINTS.ts`)
- **Types**: PascalCase with `.types.ts` suffix (e.g., `User.types.ts`)

## 🚀 Development Workflow

1. **Setup**: `npm install`
2. **Development**: `npm run dev`
3. **Type Checking**: `npm run type-check`
4. **Linting**: `npm run lint`
5. **Build**: `npm run build`
6. **Clean**: `npm run clean`

## 📊 Benefits of This Structure

- **Clean Root**: Configuration files organized in dedicated directory
- **Clear Separation**: Source, config, docs, and data clearly separated
- **Easy Maintenance**: Related files grouped logically
- **Scalable**: Structure supports project growth
- **Professional**: Follows industry best practices
- **Team-Friendly**: Easy for new developers to understand

## 🔄 Migration Notes

- All configuration files moved to `config/` directory
- Path references updated in all config files
- Package.json scripts updated for new structure
- Next.js config created to reference new locations
- Comprehensive .gitignore added
