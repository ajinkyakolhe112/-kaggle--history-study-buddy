# Project Structure

This document outlines the organized structure of the History Study Buddy project.

## 📁 Directory Organization

### Root Level
```
history-study-buddy/
├── src/             # Source code
├── docs/            # Documentation
├── ai/              # AI model files
├── data/            # Dataset files
├── node_modules/    # Dependencies
├── tailwind.config.js    # Tailwind CSS configuration
├── postcss.config.js     # PostCSS configuration
├── next.config.js        # Next.js configuration
└── tsconfig.json         # TypeScript configuration
```

### Configuration Files (Root Level)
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
- Configuration: `tsconfig.json` (root level)
- Path mapping: `@/*` → `src/*`

### Tailwind CSS
- Configuration: `tailwind.config.js` (root level)
- Content paths configured for `src/` directory structure

### PostCSS
- Configuration: `postcss.config.js` (root level)
- Automatically references tailwind config

### Next.js
- Configuration: `next.config.js` (root level)
- All config files are now in the root directory for better compatibility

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

- **Clean Root**: Configuration files are now in the root directory for better Next.js compatibility
- **Clear Separation**: Source, config, docs, and data clearly separated
- **Easy Maintenance**: Related files grouped logically
- **Scalable**: Structure supports project growth
- **Professional**: Follows industry best practices
- **Team-Friendly**: Easy for new developers to understand

## 🔄 Migration Notes

- All configuration files moved to root directory for better Next.js compatibility
- Path references updated in all config files to use absolute paths from root
- Package.json scripts updated for new structure
- Next.js config simplified and optimized
- Comprehensive .gitignore maintained
