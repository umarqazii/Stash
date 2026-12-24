# Stash

Stash is a Flutter wishlist and monthly budget tracker for Android and iOS. The wishlist tracks purchase targets and savings. Finance tracks monthly income and expenses.

## Using the app

1. Tap **Add item** and enter a name and target price. You can add a photo from your device or provide an image URL.
2. Under **Account allocations**, enter an account name and the amount you’ve already set aside. Add more accounts as needed, then tap **Save item**.
3. Check the savings overview for the amount saved, the combined target, and what’s left. Amounts are shown in whole Pakistani rupees with comma separators, such as **Rs. 85,000**.
4. Tap an item to edit it, or drag its handle to reorder the **To buy** list. Open the item’s menu to delete it or move it to **Purchased**. You can move a purchased item back to **To buy** from the same menu.

The savings overview totals items in **To buy**. The wishlist uses SharedPreferences and opens without an account. Images added by URL need an internet connection when they aren’t already cached.

## Finance sync

Open Finance from the wallet icon. Income and expenses save to Isar immediately, including when offline. On Android with cloud configuration supplied, open **Finance sync** from the cloud icon, choose **Continue with Google**, then tap **Link this device**. Use the same Google account on each Android device you want to sync. On iOS, Finance stays local.

Linking queues the Finance records already on the device. Pending edits survive a restart and sync after the app resumes or retries while open. For edits to the same record on multiple devices, the last edit accepted by Supabase becomes current. Each installation links its local Finance data to one account.

### Set up the existing Supabase project

1. In your Supabase project, apply [the Finance migration](supabase/migrations/20261219000100_stash_finance.sql) using its SQL Editor.
2. Register the Android app's package name (`com.example.goals`) and signing certificate SHA-1 as an Android OAuth client in the Google Cloud project that contains your web OAuth client. Stash uses that web client ID for its native Android Google account picker.

## Run locally

Install Flutter stable with Dart 3.10 or newer and set up an Android emulator, iOS simulator, or connected device. Running on iOS requires macOS and Xcode.

From the project directory, run:

```sh
flutter pub get
flutter run
```

To enable Android Finance sync, copy `.env.example` to `.env` if you don’t already have one. Fill in the Supabase project URL, its publishable or legacy anon key, and the Google OAuth web client ID. Then launch with:

```sh
flutter run --dart-define-from-file=.env
```

Git ignores `.env`. These values are embedded in the Android build, so use only public client configuration. Keep Supabase secret and service-role keys, database passwords, Google OAuth client secrets, and signing keys out of both the repository and the app configuration. Finance access is enforced by Supabase Row Level Security.

The repository includes an FVM configuration. If you use FVM, run `fvm install` from the project directory and prefix the Flutter commands with `fvm`.

## Development checks

```sh
flutter analyze
flutter test
```

The main screen is in `lib/screens/home_screen.dart`, the item editor is in `lib/widgets/item_form_dialog.dart`, and local persistence is in `lib/services/storage_service.dart`. Widget tests live in `test/widget_test.dart`.

### Projection

Projection uses one reusable plan. On the first open after upgrading, it carries over the current month and keeps the old monthly records in Isar. **Reset** clears checkmarks and removes custom expenses while keeping income and default expense edits.

To enable sync, apply [the Projection migration](supabase/migrations/20261219000200_stash_projection.sql) in Supabase. In Projection on Android, open the cloud icon and link the same Google account on each device. An existing cloud plan supplies the starting point on additional devices, and offline changes queued on that device are applied on sync. When both devices edit the same expense, the last change accepted by Supabase wins.

### Bike sync

Bike saves fillings and calculation overrides to its own Isar database. On Android, open **Bike → cloud icon → Link Bike** to use the same Google account across devices. Existing fillings are preserved during the upgrade. The first linked device supplies the initial cloud history. Additional devices load that history and apply their queued edits. Link the device with your real filling history first.

Offline changes, including deletions, survive restarts and sync when the app is open or resumes. If two devices edit the same filling, the last change accepted by Supabase wins. The Bike database migration is [included here](supabase/migrations/20261219000300_stash_bike.sql).
