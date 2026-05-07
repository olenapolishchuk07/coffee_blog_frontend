# ☕ Смачні Нотатки — Frontend для Rails

## Що в цьому ZIP

```
app/
├── assets/stylesheets/
│   └── blog.css                ← всі стилі блогу
├── controllers/
│   └── posts_controller.rb     ← контролер з фільтром по категорії
└── views/
    ├── layouts/
    │   └── application.html.erb  ← шапка сайту
    └── posts/
        ├── index.html.erb        ← головна сторінка
        ├── show.html.erb         ← сторінка поста
        ├── new.html.erb          ← форма створення
        ├── edit.html.erb         ← форма редагування
        └── _form.html.erb        ← спільна форма (partial)

db/migrate/
└── TIMESTAMP_create_posts.rb   ← міграція (тільки якщо таблиця ще не існує)
```

---

## Як вставити у свій проєкт

### 1. Скопіюй файли
```bash
# Просто скопіюй кожен файл у відповідну папку твого Rails-проєкту
```

### 2. Підключи стилі в application.css
Відкрий `app/assets/stylesheets/application.css` і додай:
```css
*= require blog
```
АБО якщо в тебе `application.scss`:
```scss
@import 'blog';
```

### 3. Перевір routes.rb
Переконайся що в `config/routes.rb` є:
```ruby
Rails.application.routes.draw do
  resources :posts
  root 'posts#index'
end
```

### 4. Перевір модель Post
Модель повинна мати поля: `title`, `body`, `category`.

Якщо поля `category` ще немає — виконай:
```bash
rails generate migration AddCategoryToPosts category:string
rails db:migrate
```

### 5. Запусти сервер
```bash
rails server
```

Відкрий http://localhost:3000 🎉

---

## Категорії
- `recipes`     → 🍳 Рецепти
- `ingredients` → 🌿 Інгредієнти
- `places`      → 🍽️ Заклади
- `other`       → 📝 Інше
