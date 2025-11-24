import { bootstrapApplication } from '@angular/platform-browser';
import { appConfig } from './app/app.config';
import { AppComponent } from './app/app'; // <--- Corregido: Importamos AppComponent

bootstrapApplication(AppComponent, appConfig) // <--- Corregido: Usamos AppComponent
  .catch((err) => console.error(err));