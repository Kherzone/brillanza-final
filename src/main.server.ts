import { BootstrapContext, bootstrapApplication } from '@angular/platform-browser';
import { AppComponent } from './app/app'; // <--- Aquí importas AppComponent
import { config } from './app/app.config.server';

const bootstrap = (context: BootstrapContext) =>
  // 👇 AQUÍ ESTABA EL ERROR: Cambia 'App' por 'AppComponent'
  bootstrapApplication(AppComponent, config, context);

export default bootstrap;