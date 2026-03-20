// Создаём пользователя для приложения
db = db.getSiblingDB('nivkh_corpus');

db.createUser({
  user: 'app_user',
  pwd: 'app_password',
  roles: [
    { role: 'readWrite', db: 'nivkh_corpus' }
  ]
});

// Создаём коллекцию для предложений
db.createCollection('sentences');
