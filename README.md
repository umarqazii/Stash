# Stash

Stash is a single-screen Flutter wishlist for Android and iOS. Add things you want to buy, set a target price for each item, and track what you’ve set aside across bank accounts, cash, or other savings sources.

## Using the app

1. Tap **Add item** and enter a name and target price. You can add a photo from your device or provide an image URL.
2. Under **Account allocations**, enter an account name and the amount you’ve already set aside. Add more accounts as needed, then tap **Save item**.
3. Check the savings overview for the amount saved, the combined target, and what’s left. Amounts are shown in whole Pakistani rupees with comma separators, such as **Rs. 85,000**.
4. Tap an item to edit it, or drag its handle to reorder the **To buy** list. Open the item’s menu to delete it or move it to **Purchased**. You can move a purchased item back to **To buy** from the same menu.

The savings overview totals items in **To buy**. Wishlist data is stored locally on the device with SharedPreferences. The app requires no account or backend. Images added by URL need an internet connection when they aren’t already cached.

## Run locally

Install Flutter stable with Dart 3.10 or newer and set up an Android emulator, iOS simulator, or connected device. Running on iOS requires macOS and Xcode.

From the project directory, run:

```sh
flutter pub get
flutter run
```

The repository includes an FVM configuration. If you use FVM, run `fvm install` from the project directory and prefix the Flutter commands with `fvm`.

## Development checks

```sh
flutter analyze
flutter test
```

The main screen is in `lib/screens/home_screen.dart`, the item editor is in `lib/widgets/item_form_dialog.dart`, and local persistence is in `lib/services/storage_service.dart`. Widget tests live in `test/widget_test.dart`.
