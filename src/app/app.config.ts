import { ApplicationConfig, provideZoneChangeDetection } from '@angular/core';
import { provideRouter, withComponentInputBinding } from '@angular/router';
import { routes } from './app.routes';
import { provideHttpClient, withFetch } from '@angular/common/http';

export const appConfig: ApplicationConfig = {
  providers: [
    // 👇 ESTA LÍNEA ES LA SOLUCIÓN AL ERROR NG0908
    provideZoneChangeDetection({ eventCoalescing: true }), 

    provideRouter(routes, withComponentInputBinding()),
    provideHttpClient(withFetch())
  ]
};