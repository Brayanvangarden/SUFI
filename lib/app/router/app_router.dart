import 'package:go_router/go_router.dart';

import '../../features/products/presentation/pages/edit_product_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/products/presentation/pages/products_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/shopping_list/presentation/pages/shopping_list_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../shell/app_shell.dart';
import '../../features/products/presentation/pages/create_product_page.dart';
import '../../features/inventory_movements/presentation/pages/inventory_movement_detail_page.dart';
import '../../features/inventory_movements/presentation/pages/inventory_movement_form_page.dart';
import '../../features/inventory_movements/presentation/pages/inventory_movement_history_page.dart';
import '../../shared/enums/movement_type.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      name: 'splash',
      builder: (context, state) => const SplashPage(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return AppShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              name: 'home',
              builder: (context, state) {
                return const DashboardPage();
              },
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/products',
              name: 'products',
              builder: (context, state) {
                return const ProductsPage();
              },
              routes: [
                GoRoute(
                  path: 'create',
                  name: 'create-product',
                  builder: (context, state) {
                    return const CreateProductPage();
                  },
                ),
                GoRoute(
                  path: ':id/edit',
                  name: 'edit-product',
                  builder: (context, state) {
                    final productId = int.parse(state.pathParameters['id']!);

                    return EditProductPage(productId: productId);
                  },
                ),
                GoRoute(
                  path: 'movements',
                  name: 'inventory-movements',
                  builder: (context, state) {
                    final productId = int.tryParse(
                      state.uri.queryParameters['productId'] ?? '',
                    );
                    return InventoryMovementHistoryPage(
                      initialProductId: productId,
                    );
                  },
                  routes: [
                    GoRoute(
                      path: 'new',
                      name: 'create-inventory-movement',
                      builder: (context, state) {
                        final productId = int.tryParse(
                          state.uri.queryParameters['productId'] ?? '',
                        );
                        final typeName = state.uri.queryParameters['type'];
                        final type = typeName == null
                            ? null
                            : MovementType.values.asNameMap()[typeName];
                        return InventoryMovementFormPage(
                          initialProductId: productId,
                          initialType: type,
                        );
                      },
                    ),
                    GoRoute(
                      path: ':movementId',
                      name: 'inventory-movement-detail',
                      builder: (context, state) => InventoryMovementDetailPage(
                        movementId:
                            int.tryParse(
                              state.pathParameters['movementId'] ?? '',
                            ) ??
                            -1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/shopping-list',
              name: 'shopping-list',
              builder: (context, state) {
                return const ShoppingListPage();
              },
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              name: 'settings',
              builder: (context, state) {
                return const SettingsPage();
              },
            ),
          ],
        ),
      ],
    ),
  ],
);
