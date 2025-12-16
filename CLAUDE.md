# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Rails 8.1 accounting application using PostgreSQL, Hotwire (Turbo + Stimulus), and Tailwind CSS 4. It uses the Propshaft asset pipeline with jsbundling-rails and cssbundling-rails for JavaScript and CSS compilation.

## Common Commands

### Development
```bash
bin/dev              # Start development server with foreman (Rails + JS + CSS watchers)
bin/rails server     # Start Rails server only
```

### Testing
```bash
bundle exec rspec                    # Run all specs
bundle exec rspec spec/models/       # Run model specs
bundle exec rspec spec/path/to_spec.rb:42  # Run single test at line 42
```

### Code Quality
```bash
bin/rubocop          # Ruby linting (Rails Omakase style)
bin/brakeman         # Security analysis
bin/bundler-audit    # Gem vulnerability audit
bin/ci               # Run full CI pipeline (setup, lint, security)
```

### Database
```bash
bin/rails db:create db:migrate       # Create and migrate database
bin/rails db:reset                   # Drop, create, migrate, seed
```

### Assets
```bash
yarn build           # Bundle JavaScript with esbuild
yarn build:css       # Compile Tailwind CSS
```

## Architecture

### Authentication
Custom session-based authentication (not Devise) implemented via:
- `Authentication` concern (`app/controllers/concerns/authentication.rb`) - included in ApplicationController
- `User` model with `has_secure_password` (bcrypt)
- `Session` model tracks user sessions with IP and user agent
- `Current` model for request-local current user/session access

Controllers use `allow_unauthenticated_access` to permit public routes. All routes require authentication by default.

### Database
PostgreSQL with Solid adapters for Rails infrastructure:
- `solid_cache` - database-backed cache
- `solid_queue` - database-backed Active Job backend
- `solid_cable` - database-backed Action Cable backend

### Frontend
- Tailwind CSS 4 via @tailwindcss/cli
- Stimulus for JavaScript controllers
- Turbo for SPA-like navigation
- esbuild for JS bundling
