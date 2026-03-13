import '../models/menu_item.dart';
import '../models/restaurant.dart';

// Using network placeholder images for food items
const _foodBase = 'https://images.unsplash.com/photo-';

final List<Restaurant> mockRestaurants = [
  Restaurant(
    id: 'r1',
    name: 'Panda House',
    bannerUrl: '${_foodBase}1569050467-61d29239d9d4?w=800',
    logoUrl: '${_foodBase}1582169296194-e4d644c48063?w=200',
    location: '5th Settlement, New Cairo',
    phone: '+20150323874',
    rating: 4.7,
    openingHours: const [
      OpeningHours(day: 'Mon', open: '10:00 AM', close: '11:00 PM'),
      OpeningHours(day: 'Tue', open: '10:00 AM', close: '11:00 PM'),
      OpeningHours(day: 'Wed', open: '10:00 AM', close: '11:00 PM'),
      OpeningHours(day: 'Thu', open: '10:00 AM', close: '11:00 PM'),
      OpeningHours(day: 'Fri', open: '10:00 AM', close: '12:00 AM'),
      OpeningHours(day: 'Sat', open: '10:00 AM', close: '12:00 AM'),
      OpeningHours(day: 'Sun', open: '12:00 PM', close: '10:00 PM'),
    ],
    categories: ['Panda Meals', 'Chicken', 'Appetizers', 'Seafood', 'Sweets'],
    menu: [
      MenuItem(
        id: 'm1',
        name: 'Panda Noodles Soup with Chicken',
        description: 'Comforting noodles in rich broth with tender chicken slices and fresh vegetables',
        price: 155,
        imageUrl: '${_foodBase}1569050467-61d29239d9d4?w=400',
        category: 'Chicken',
        portions: ['Small', 'Medium', 'Large'],
        nutrition: const NutritionInfo(calories: 380, protein: 28, fats: 10, carbs: 42),
        extras: const [
          ExtraItem(id: 'e1', name: 'Gr.Rice 200mg (50cc)', price: 25),
          ExtraItem(id: 'e2', name: 'Gr.Rice 300mg (75cc)', price: 35),
          ExtraItem(id: 'e3', name: 'Roasted Almonds (100g)', price: 20),
        ],
        ingredients: const [
          Ingredient(name: 'Shrimp', amount: '150g'),
          Ingredient(name: 'Roasted Almonds', amount: '5g'),
        ],
      ),
      MenuItem(
        id: 'm2',
        name: 'Chicken B.B.Q Plate',
        description: 'Smoky BBQ chicken with grilled veggies, served with rice and house sauce',
        price: 180,
        imageUrl: '${_foodBase}1598514503015-8d0c1d0c9b8c?w=400',
        category: 'Chicken',
        portions: ['Regular', 'Large'],
        nutrition: const NutritionInfo(calories: 520, protein: 42, fats: 18, carbs: 38),
        extras: const [
          ExtraItem(id: 'e1', name: 'Gr.Rice 200mg (50cc)', price: 25),
          ExtraItem(id: 'e4', name: 'Extra Sauce', price: 15),
        ],
        ingredients: const [
          Ingredient(name: 'Chicken Breast', amount: '250g'),
          Ingredient(name: 'BBQ Sauce', amount: '30ml'),
        ],
      ),
      MenuItem(
        id: 'm3',
        name: 'Mediterranean Chicken Quinoa Bowl',
        description: 'Wholesome quinoa bowl with grilled chicken, roasted veggies and tahini dressing',
        price: 315,
        imageUrl: '${_foodBase}1546069901-ba9599a7e63c?w=400',
        category: 'Panda Meals',
        portions: ['Small', 'Medium', 'Large'],
        nutrition: const NutritionInfo(calories: 472, protein: 37, fats: 12, carbs: 58),
        extras: const [
          ExtraItem(id: 'e1', name: 'Gr.Rice 200mg (50cc)', price: 25),
          ExtraItem(id: 'e2', name: 'Gr.Rice 300mg (75cc)', price: 35),
          ExtraItem(id: 'e3', name: 'Roasted Almonds (100g)', price: 20),
        ],
        ingredients: const [
          Ingredient(name: 'Shrimp', amount: '150g'),
          Ingredient(name: 'Roasted Almonds', amount: '5g'),
        ],
      ),
      MenuItem(
        id: 'm4',
        name: 'Chicken Cashew Nut Plate',
        description: 'Stir-fried chicken with crunchy cashews, peppers and savory sauce',
        price: 185,
        imageUrl: '${_foodBase}1512058564366-18510be2db19?w=400',
        category: 'Chicken',
        portions: ['Regular', 'Large'],
        nutrition: const NutritionInfo(calories: 445, protein: 36, fats: 20, carbs: 30),
        extras: const [
          ExtraItem(id: 'e1', name: 'Gr.Rice 200mg (50cc)', price: 25),
        ],
        ingredients: const [
          Ingredient(name: 'Chicken Breast', amount: '220g'),
          Ingredient(name: 'Cashew Nuts', amount: '40g'),
        ],
      ),
      MenuItem(
        id: 'm5',
        name: 'Chicken Meal',
        description: 'Classic tender chicken meal with sides and house-special marinade',
        price: 160,
        imageUrl: '${_foodBase}1432139509613-5ec7898554ad?w=400',
        category: 'Panda Meals',
        portions: ['Regular', 'Large'],
        nutrition: const NutritionInfo(calories: 390, protein: 32, fats: 14, carbs: 35),
        extras: const [
          ExtraItem(id: 'e4', name: 'Extra Sauce', price: 15),
        ],
        ingredients: const [
          Ingredient(name: 'Chicken Thigh', amount: '200g'),
          Ingredient(name: 'Herbs', amount: '10g'),
        ],
      ),
    ],
  ),
  Restaurant(
    id: 'r2',
    name: 'Green Garden',
    bannerUrl: '${_foodBase}1512621776951-a57ef161fefe?w=800',
    logoUrl: '${_foodBase}1490818715691-1c71e41b9b30?w=200',
    location: 'Maadi, Cairo',
    phone: '+20112345678',
    rating: 4.5,
    openingHours: const [
      OpeningHours(day: 'Mon', open: '09:00 AM', close: '10:00 PM'),
      OpeningHours(day: 'Tue', open: '09:00 AM', close: '10:00 PM'),
      OpeningHours(day: 'Wed', open: '09:00 AM', close: '10:00 PM'),
      OpeningHours(day: 'Thu', open: '09:00 AM', close: '10:00 PM'),
      OpeningHours(day: 'Fri', open: '09:00 AM', close: '11:00 PM'),
      OpeningHours(day: 'Sat', open: '09:00 AM', close: '11:00 PM'),
      OpeningHours(day: 'Sun', open: '11:00 AM', close: '09:00 PM'),
    ],
    categories: ['Salads', 'Bowls', 'Wraps', 'Juices'],
    menu: [
      MenuItem(
        id: 'g1',
        name: 'Grilled Salmon Bowl',
        description: 'Fresh grilled salmon over brown rice with steamed broccoli and lemon dressing',
        price: 280,
        imageUrl: '${_foodBase}1467003909585-2f8a72700288?w=400',
        category: 'Bowls',
        portions: ['Regular', 'Large'],
        nutrition: const NutritionInfo(calories: 510, protein: 45, fats: 22, carbs: 32),
        extras: const [
          ExtraItem(id: 'e5', name: 'Extra Salmon', price: 60),
          ExtraItem(id: 'e6', name: 'Avocado', price: 30),
        ],
        ingredients: const [
          Ingredient(name: 'Salmon Fillet', amount: '180g'),
          Ingredient(name: 'Brown Rice', amount: '150g'),
        ],
      ),
      MenuItem(
        id: 'g2',
        name: 'Quinoa Power Salad',
        description: 'Energizing quinoa with roasted chickpeas, kale, cherry tomatoes and lemon tahini',
        price: 195,
        imageUrl: '${_foodBase}1546069901-ba9599a7e63c?w=400',
        category: 'Salads',
        portions: ['Regular', 'Large'],
        nutrition: const NutritionInfo(calories: 320, protein: 14, fats: 10, carbs: 45),
        extras: const [
          ExtraItem(id: 'e7', name: 'Grilled Chicken', price: 45),
          ExtraItem(id: 'e8', name: 'Feta Cheese', price: 20),
        ],
        ingredients: const [
          Ingredient(name: 'Quinoa', amount: '100g'),
          Ingredient(name: 'Chickpeas', amount: '80g'),
          Ingredient(name: 'Kale', amount: '60g'),
        ],
      ),
    ],
  ),
];

// Recommended meals across all restaurants
List<MenuItem> get recommendedMeals => mockRestaurants
    .expand((r) => r.menu)
    .take(4)
    .toList();

// Food categories for home screen
const List<Map<String, dynamic>> foodCategories = [
  {'label': 'Burgers', 'icon': '🍔'},
  {'label': 'Bakery', 'icon': '🥐'},
  {'label': 'Drinks', 'icon': '🥤'},
  {'label': 'Wraps', 'icon': '🌯'},
  {'label': 'Coffee', 'icon': '☕'},
  {'label': 'Sweets', 'icon': '🍰'},
];
