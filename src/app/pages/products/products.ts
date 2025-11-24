import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { HttpClient } from '@angular/common/http';
import { RouterLink } from '@angular/router';

@Component({
  selector: 'app-products',
  standalone: true,
  imports: [CommonModule, RouterLink],
  templateUrl: './products.html', // <--- Nombre corto
  styleUrl: './products.css'      // <--- Nombre corto
})
export class ProductsComponent implements OnInit {
  products: any[] = [];
  constructor(private http: HttpClient) {}

  ngOnInit() {
    // Conexión al backend
    this.http.get<any[]>('http://localhost:3000/api/productos')
      .subscribe(data => this.products = data);
  }
}