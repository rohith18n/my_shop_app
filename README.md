# My Shop App

A Flutter e-commerce application built based on the provided Figma design with a sleek, modern, and natural aesthetic.

## 🛠️ Tech Stack & Requirements

- **Flutter**: Latest stable SDK
- **State Management**: `GetX` — reactive state and route management
- **HTTP Client**: `http` — API consumption
- **Local Storage**: `shared_preferences` — persists login session across app restarts

## 🚀 Steps to Run the Project

1. Ensure Flutter is installed on your machine.
2. Navigate into the project folder:
   ```bash
   cd my_shop_app
   ```
3. Fetch dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```

## 📱 Features

- **Auto Login**: Once logged in, users are redirected directly to the Home Screen on subsequent app launches. Session is cleared on logout.
- **Logout**: A logout button at the top-right of the Home Screen clears the session and redirects to Login.
- **Home Screen**: Promotional banner carousel, category grid, Featured Products and Daily Best Selling horizontal lists.
- **Product List**:  grid view of products with image fallback to `Icons.image` on load failure.
- **Product Details**: Full product info, image gallery, and static Add to Cart button. Related products listed at the bottom.
- **Cart (In-Memory)**: Managed via `GetX` (`CartController`). Supports add, increment, and decrement. Product cards show a live quantity selector when an item is in the cart.
- **Custom Font**: The app uses the **Lufga** font (Fontspring DEMO) declared in `pubspec.yaml`.
- **Bottom Navigation Bar**: Home, Categories, Cart, and Profile tabs.



## ⚠️ Known Issues / Limitations

1. Some product images from the mock API return HTTP 404. These gracefully fall back to `Icons.image` as the placeholder.
