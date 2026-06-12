import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Core
import 'core/theme/app_theme.dart';

// Data
import 'data/datasources/api_service.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'data/repositories/producto_repository_impl.dart';

// Domain - Use Cases
import 'domain/usecases/login_usecase.dart';
import 'domain/usecases/get_productos_usecase.dart';
import 'domain/usecases/search_productos_usecase.dart';
import 'domain/usecases/get_producto_usecase.dart';
import 'domain/usecases/create_producto_usecase.dart';
import 'domain/usecases/update_producto_usecase.dart';
import 'domain/usecases/delete_producto_usecase.dart';

// Presentation - ViewModels
import 'presentation/viewmodels/auth_viewmodel.dart';
import 'presentation/viewmodels/producto_viewmodel.dart';

// Presentation - Screens
import 'presentation/screens/splash_screen.dart';
import 'presentation/screens/login_screen.dart';
import 'presentation/screens/productos_screen.dart';
import 'presentation/screens/producto_detail_screen.dart';
import 'presentation/screens/producto_form_screen.dart';

void main() {
  runApp(const ProductosApp());
}

class ProductosApp extends StatelessWidget {
  const ProductosApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ── Inyección de dependencias ──────────────────────────────
    // Capa de datos.
    final apiService = ApiService();
    final authRepository = AuthRepositoryImpl(apiService);
    final productoRepository = ProductoRepositoryImpl(apiService);

    // Capa de dominio (use cases).
    final loginUseCase = LoginUseCase(authRepository);
    final getProductosUseCase = GetProductosUseCase(productoRepository);
    final searchProductosUseCase = SearchProductosUseCase(productoRepository);
    final getProductoUseCase = GetProductoUseCase(productoRepository);
    final createProductoUseCase = CreateProductoUseCase(productoRepository);
    final updateProductoUseCase = UpdateProductoUseCase(productoRepository);
    final deleteProductoUseCase = DeleteProductoUseCase(productoRepository);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthViewModel(
            loginUseCase: loginUseCase,
            authRepository: authRepository,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ProductoViewModel(
            getProductos: getProductosUseCase,
            searchProductos: searchProductosUseCase,
            getProducto: getProductoUseCase,
            createProducto: createProductoUseCase,
            updateProducto: updateProductoUseCase,
            deleteProducto: deleteProductoUseCase,
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Productos App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,

        // ── Rutas ─────────────────────────────────────────────
        initialRoute: '/',
        routes: {
          '/': (_) => const SplashScreen(),
          '/login': (_) => const LoginScreen(),
          '/productos': (_) => const ProductosScreen(),
          '/producto-detalle': (_) => const ProductoDetailScreen(),
          '/producto-form': (_) => const ProductoFormScreen(),
        },
      ),
    );
  }
}
