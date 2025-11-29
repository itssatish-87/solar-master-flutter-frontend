// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:provider/provider.dart';
// import '../../features/about/screens/about_screen.dart';
// import '../../features/auth/providers/auth_provider.dart';
// import '../../features/auth/screens/login_screen.dart';
// import '../../features/auth/screens/register_screen.dart';
// import '../../features/auth/screens/user_screen.dart';
// import '../../features/cart/screens/cart_screen.dart';
// import '../../features/faq/screens/faq_screen.dart';
// import '../../features/home/screens/home_screen.dart';
// import '../../features/home/models/product_model.dart';
// import '../../features/products/models/product_details_model.dart';
// import '../../features/products/screens/product_details_screen.dart';
// import '../../features/settings/screens/settings_screen.dart';
// import '../../features/shop/screens/shop_screen.dart';
// import '../../features/splash/screens/splash_screen.dart';
// import '../../features/wishlist/screens/wishlist_screen.dart';
// import '../../shared/widgets/main_scaffold.dart';
// import '../../shared/widgets/placeholder_screen.dart';
//
// final _rootNavigatorKey = GlobalKey<NavigatorState>();
//
// class AppRouter {
//   static GoRouter routerFor(BuildContext context) {
//     final authProvider = Provider.of<AuthProvider>(context, listen: true);
//
//     return GoRouter(
//       navigatorKey: _rootNavigatorKey,
//       refreshListenable: authProvider,
//       initialLocation: '/splash',
//       redirect: (BuildContext context, GoRouterState state) {
//         final isLoggedIn = authProvider.isLoggedIn;
//         final isInitialized = authProvider.initialized;
//         if (!isInitialized) {
//           return state.matchedLocation == '/splash' ? null : '/splash';
//         }
//
//         final isLoggingIn = state.matchedLocation == '/login' || state.matchedLocation == '/register';
//
//         // if (!isLoggedIn && state.matchedLocation == '/user') {return '/login';}
//         // if (!isLoggedIn && !isLoggingIn) return '/login';
//         if (isLoggedIn && isLoggingIn) { return '/home'; }
//         if (!isLoggedIn &&
//             (state.matchedLocation == '/checkout' || state.matchedLocation == '/user')) {
//           return '/login';
//         }
//         return null;
//       },
//       routes: [
//         GoRoute(path: '/splash',builder: (context, state) => const SplashScreen(),),
//         GoRoute(path: '/login',builder: (context, state) => const LoginScreen(),),
//         GoRoute(path: '/register', builder: (context, state) => const RegisterScreen(),),
//         StatefulShellRoute.indexedStack(
//           builder: (context, state, navigationShell) {
//             return MainScaffold(navigationShell: navigationShell);
//           },
//           branches: [
//             // home
//             StatefulShellBranch(routes: [GoRoute(path: '/home', builder: (context, state) => const HomeScreen())],),
//             // shop
//             StatefulShellBranch(
//               routes: [
//                 GoRoute(
//                   path: '/shop',
//                   builder: (context, state) => const ShopScreen(),
//                   // We have moved the product details route to be a child of the shop route.
//                   routes: [
//                     GoRoute(
//                       path: '/product/:id',
//                       builder: (context, state) {
//                         final productId = state.pathParameters['id']!;
//                         return ProductDetailsScreen(productId: productId);
//                       },
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//             // wishlist
//             StatefulShellBranch(routes: [GoRoute(path: '/wishlist', builder: (context, state) => const WishlistScreen())],),
//             // user
//             StatefulShellBranch(routes: [GoRoute(path: '/user', builder: (context, state) => const UserScreen())],),
//             // settings
//             StatefulShellBranch(routes: [GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen())],),
//           ],
//         ),
//
//         // This top-level route is now removed because it's a child of /shop
//         // GoRoute(
//         //   path: '/product/:id',
//         // ),
//
//         GoRoute(path: '/cart', builder: (context, state) => const CartScreen()),
//         GoRoute(path: '/about-us', builder: (context, state) => const AboutScreen()),
//         GoRoute(path: '/faq', builder: (context, state) => const FaqScreen()),
//         GoRoute(path: '/blogs', builder: (context, state) => const PlaceholderScreen(title: 'Blogs')),
//         GoRoute(path: '/terms', builder: (context, state) => const PlaceholderScreen(title: 'Terms and Conditions')),
//         GoRoute(path: '/privacy', builder: (context, state) => const PlaceholderScreen(title: 'Privacy Policy')),
//         GoRoute(path: '/refund', builder: (context, state) => const PlaceholderScreen(title: 'Refund Policy')),
//         GoRoute(path: '/track-order', builder: (context, state) => const PlaceholderScreen(title: 'Track Order')),
//         GoRoute(path: '/contact', builder: (context, state) => const PlaceholderScreen(title: 'Contact Us')),
//       ],
//     );
//   }
// }
//
