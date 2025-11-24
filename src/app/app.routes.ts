import { Routes } from '@angular/router';

// Importamos los componentes desde sus archivos
import { HomeComponent } from './pages/home/home';
import { ProductsComponent } from './pages/products/products';
import { ProductDetailComponent } from './pages/product-detail/product-detail';
import { AdminComponent } from './pages/admin/admin';

// ESTO ES LO QUE BUSCA ANGULAR 👇
export const routes: Routes = [
  { path: '', component: HomeComponent },
  { path: 'coleccion', component: ProductsComponent },
  { path: 'producto/:id', component: ProductDetailComponent },
  { path: 'admin', component: AdminComponent },
  { path: '**', redirectTo: '' }
];