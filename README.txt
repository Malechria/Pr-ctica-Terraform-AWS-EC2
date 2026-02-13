# Despliegue de Infraestructura en AWS con Terraform

Este proyecto automatiza la creación de una instancia EC2 en Amazon Web Services (AWS) utilizando Terraform. Implementa un diseño modular separando la lógica del recurso (módulo `vm`) de la configuración del entorno.

## Requisitos Previos

* **Terraform** (v1.0 o superior)
* **AWS CLI** configurado con credenciales de acceso.
* Una cuenta de AWS activa (con permisos para crear recursos EC2).

## Estructura del Proyecto

* `main.tf`: Archivo raíz que define el proveedor (AWS) y llama a los módulos.
* `vm/`: Módulo personalizado que encapsula la configuración de la instancia EC2.
* `prod.tfvars`: Archivo de variables para definir el entorno (AMI, Región, Tipo de Instancia).

## Configuración y Uso

### 1. Inicialización
Descarga los plugins necesarios del proveedor AWS:
```bash
terraform init