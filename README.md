## Run the application

This is a Flutter project. From the workspace root, run:

```powershell
cd .\cruz_mobprog
flutter pub get
flutter run -d chrome
```

Alternatively, open the workspace in VS Code and use **Run > Start Debugging** with the
**Cruz MobProg (Chrome)** configuration.

## Discussion

### Integrating widgets into other screens

I integrated reusable widgets by importing them into the screens that need them and passing screen-specific data through their constructors. `HomeScreen` combines `NewsFeedScreen`, `NotificationScreen`, and `ProfileScreen` in a `PageView`, while its bottom navigation bar changes the selected page. `NewsFeedScreen` creates a `PostCard` for each post and passes the author, message, date, like count, and image paths. Tapping a card opens `DetailScreen` with that post's information. `NotificationScreen` uses the `Notification` widget from `custom_info.dart` to show each notification with its author, message, date, and avatar. `ProfileScreen` reuses `PostCard`, `CustomInformation`, `CustomButton`, and `CustomText` in its Posts and About sections. This keeps the presentation reusable and lets each screen choose the data it displays.

### Challenges and how I addressed them

One challenge was supporting both network images and bundled image files. Network URLs use `Image.network` or `NetworkImage`, while local files use `Image.asset` or `AssetImage`. I added the local images to `pubspec.yaml` and made the widgets choose the correct image provider based on the path. This lets post details, notifications, and profile posts show the right image without treating a local path as a web URL. I also added fallback person icons for posts and notifications that do not have an avatar.

Another challenge was combining tabs and scrolling content without unbounded-height layout errors. I placed the profile's `TabBarView` inside a `SizedBox` with a fixed height so it can be used within the surrounding scroll view. I also made `DetailScreen` stateful so tapping Like updates the count immediately. Passing matching constructor values from each screen to its widgets helped resolve missing or inconsistent data, while `ScreenUtil` keeps dimensions and text sizes consistent across screens.
