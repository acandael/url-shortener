# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

A Rails 8.1 URL shortener application. Users submit long URLs, which get stored as `Link` records. Short codes are generated via base62 encoding of the link's database ID using the `ShortCode` utility class.

## Commands

- **Start dev server:** `bin/dev` (uses Procfile.dev, runs Puma + Tailwind CSS watcher)
- **Run all tests:** `bin/rails test`
- **Run a single test file:** `bin/rails test test/models/short_code_test.rb`
- **Run a single test by name:** `bin/rails test test/models/short_code_test.rb -n "test_encode_0"`
- **Database setup:** `bin/rails db:setup`
- **Run migrations:** `bin/rails db:migrate`
- **Linting:** `bin/rubocop` (rubocop-rails-omakase)
- **Security audit:** `bin/brakeman`

## Architecture

- **Ruby 3.4.1 / Rails 8.1** with SQLite3, Propshaft, Importmap, Tailwind CSS
- **`Link` model** — stores URLs with metadata (title, description, image, views_count). Validates presence of `url`. Has `recent_first` scope.
- **`ShortCode`** (plain Ruby class in `app/models/`) — base62 encode/decode converting between link IDs and short URL slugs. Not an ActiveRecord model.
- **`LinksController`** — standard `index`/`create` actions. Root route maps to `links#index`.
- **Testing** — Minitest (Rails default). Test files in `test/`.
