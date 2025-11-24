import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-admin',
  standalone: true,
  imports: [CommonModule],
  template: `<h1 style="color: white; text-align: center;">Panel de Administración</h1>`
})
export class AdminComponent {}