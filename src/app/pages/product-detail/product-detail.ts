import { Component, ElementRef, ViewChild, AfterViewInit, Input, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { HttpClient } from '@angular/common/http';
import * as THREE from 'three';

@Component({
  selector: 'app-product-detail',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './product-detail.html', // Nombre corto
  styleUrl: './product-detail.css'      // Nombre corto
})
export class ProductDetailComponent implements OnInit, AfterViewInit {
  @Input() id!: string; // Recibe el ID de la URL automáticamente
  @ViewChild('canvas3d') canvasRef!: ElementRef;
  product: any = null;

  constructor(private http: HttpClient) {}

  ngOnInit() {
    // Pedimos los datos al backend usando el ID
    if(this.id) {
      this.http.get(`http://localhost:3000/api/productos/${this.id}`)
        .subscribe(data => this.product = data);
    }
  }

  ngAfterViewInit() {
    this.init3D();
  }

  init3D() {
    // 1. Configuración Escena
    const canvas = this.canvasRef.nativeElement;
    const renderer = new THREE.WebGLRenderer({ canvas, alpha: true, antialias: true });
    renderer.setSize(canvas.clientWidth, canvas.clientHeight);
    
    const scene = new THREE.Scene();
    const camera = new THREE.PerspectiveCamera(45, canvas.clientWidth/canvas.clientHeight, 0.1, 100);
    camera.position.z = 5;

    // 2. Objeto: Anillo Dorado (Torus)
    const geometry = new THREE.TorusGeometry(1.2, 0.3, 30, 100);
    const material = new THREE.MeshStandardMaterial({ 
      color: 0xD4AF37, // Dorado
      metalness: 0.9, 
      roughness: 0.1 
    });
    const mesh = new THREE.Mesh(geometry, material);
    scene.add(mesh);

    // 3. Luces
    const light = new THREE.DirectionalLight(0xffffff, 2);
    light.position.set(5, 5, 5);
    scene.add(light);
    scene.add(new THREE.AmbientLight(0xffffff, 0.5));

    // 4. Animación (Giro)
    const animate = () => {
      requestAnimationFrame(animate);
      mesh.rotation.x += 0.005; // Giro lento
      mesh.rotation.y += 0.01;
      renderer.render(scene, camera);
    };
    animate();
  }
}