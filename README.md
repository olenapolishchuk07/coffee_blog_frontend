# ☕ Кавовий Блог

> Кулінарний щоденник з рецептами, враженнями від кав'ярень та гастрономічними відкриттями.
> Дизайн згенеровано за допомогою AI (Claude by Anthropic) та інтегровано в Ruby on Rails.

---

## 🚀 Запуск проєкту

```bash
# 1. Клонувати репозиторій
git clone https://github.com/YOUR_USERNAME/coffee-blog.git
cd coffee-blog

# 2. Встановити залежності
bundle install

# 3. Створити та налаштувати базу даних
rails db:create
rails db:migrate

# 4. (Опціонально) Завантажити тестові дані
rails db:seed

# 5. Запустити сервер
rails server
```

Відкрити у браузері: **http://localhost:3000** 🎉

---

## ✨ Функціонал

| Сторінка | URL | Опис |
|----------|-----|------|
| Index    | `/posts` | Список всіх записів з фільтрами |
| Show     | `/posts/:id` | Повний перегляд запису |
| New      | `/posts/new` | Форма створення |
| Edit     | `/posts/:id/edit` | Форма редагування |

**CRUD:** Create · Read · Update · Delete

**Категорії:** 🍳 Рецепти · 🌿 Інгредієнти · 🍽️ Заклади · 📝 Інше

---

## 🎨 Дизайн

Стиль: **editorial coffee house** — тепла редакційна естетика

- **Шрифти:** Cormorant Garamond (заголовки) + DM Sans (текст)
- **Палітра:** еспресо `#221409` · золото `#c8922a` · теракота `#c05030` · вершки `#faf6f0`
- **Особливості:** drop cap на сторінці статті, animated accent bar на картках, hero секція

---

## 🗂 Структура

```
app/
├── assets/stylesheets/
│   ├── application.css       ← підключення стилів
│   └── blog.css              ← вся дизайн-система
├── controllers/
│   └── posts_controller.rb   ← CRUD + фільтр категорій
├── models/
│   └── post.rb               ← валідації
└── views/
    ├── layouts/application.html.erb
    └── posts/
        ├── index.html.erb
        ├── show.html.erb
        ├── new.html.erb
        ├── edit.html.erb
        ├── _form.html.erb
        └── _category_badge.html.erb
config/
├── routes.rb
└── database.yml
db/
├── migrate/20240101000001_create_posts.rb
└── seeds.rb
```

---

## 🛠 Технології

- **Ruby on Rails 7.1**
- **SQLite3** — база даних
- **ERB** — шаблони
- **CSS3** — animations, Flexbox, CSS Variables
- **Google Fonts** — Cormorant Garamond + DM Sans
