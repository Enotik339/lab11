
import 'dart:async';


bool simulateError = false;

// Отримання інформації про користувача
Future<String> getUser() async {
  await Future.delayed(const Duration(seconds: 2));

  return 'Ім’я: Іван\nEmail: ivan@gmail.com';
}

// Отримання списку товарів
Future<List<String>> getProducts() async {
  await Future.delayed(const Duration(seconds: 2));

  return [
    'Ноутбук - 25000 грн',
    'Телефон - 15000 грн',
    'Навушники - 2000 грн',
    'Миша - 800 грн',
  ];
}

// Отримання історії замовлень
Future<List<String>> getOrders() async {
  await Future.delayed(const Duration(seconds: 2));

  // Перевірка обробки помилок
  if (simulateError) {
    throw Exception('Не вдалося завантажити замовлення');
  }

  return [
    'Замовлення №1 - Ноутбук',
    'Замовлення №2 - Навушники',
    'Замовлення №3 - Миша',
  ];
}

//
Future<void> main() async {
  print('Інтернет-магазин');
  print('Отримання інформації...\n');

  try {
    // Запуск троьх запитів
    final user = getUser();
    final products = getProducts();
    final orders = getOrders();

    // Очікування поки всі запити завершаться
    await Future.wait([user, products, orders]);

    // Вивід інформації про користувача
    print('ІНФОРМАЦІЯ ПРО КОРИСТУВАЧА:');
    print(await user);

    // Вивід списку товарів
    print('\nСПИСОК ТОВАРІВ:');
    for (final product in await products) {
      print('- $product');
    }

    // Вивід історії замовлень
    print('\nІСТОРІЯ ЗАМОВЛЕНЬ:');
    for (final order in await orders) {
      print('- $order');
    }
  } catch (error) {
    // Вивід помилки
    print('Помилка отримання даних: $error');
  }

  print('\nРоботу програми завершено.');
}
