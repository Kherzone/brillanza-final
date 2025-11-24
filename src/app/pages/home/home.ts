import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-home',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './home.html', // <--- Nombre corto
  styleUrl: './home.css'      // <--- Nombre corto
})
export class HomeComponent {}