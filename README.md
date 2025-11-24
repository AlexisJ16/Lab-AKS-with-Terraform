# Lab-AKS-with-Terraform

## Descripción

Este laboratorio muestra cómo desplegar un cluster de Kubernetes en Azure (AKS) utilizando Terraform, desplegar una aplicación simple con NGINX, y conectarse al cluster utilizando kubectl y Lens.

## Requisitos Previos

Antes de comenzar, asegúrate de tener instalado:

1. **Azure CLI**: [Instrucciones de instalación](https://docs.microsoft.com/es-es/cli/azure/install-azure-cli)
2. **Terraform**: [Instrucciones de instalación](https://developer.hashicorp.com/terraform/downloads)
3. **kubectl**: [Instrucciones de instalación](https://kubernetes.io/es/docs/tasks/tools/install-kubectl/)
4. **Lens** (opcional): [Descargar Lens](https://k8slens.dev/)

## Estructura del Proyecto

```
.
├── main.tf              # Recursos principales de Terraform
├── variables.tf         # Variables de configuración
├── outputs.tf           # Outputs del despliegue
├── providers.tf         # Configuración del proveedor de Azure
├── k8s/
│   └── nginx-deployment.yaml  # Manifiesto de Kubernetes para NGINX
└── README.md
```

## Paso 1: Autenticación en Azure

Inicia sesión en tu cuenta de Azure:

```bash
az login
```

Verifica tu suscripción activa:

```bash
az account show
```

## Paso 2: Desplegar el Cluster AKS con Terraform

### 2.1 Inicializar Terraform

```bash
terraform init
```

### 2.2 Revisar el Plan de Despliegue

```bash
terraform plan
```

### 2.3 Aplicar la Configuración

```bash
terraform apply
```

Escribe `yes` cuando se te solicite confirmar el despliegue.

> **Nota**: El despliegue puede tomar entre 5-10 minutos.

## Paso 3: Conectar kubectl al Cluster

Una vez completado el despliegue, configura kubectl para conectarse al cluster:

```bash
az aks get-credentials --resource-group rg-aks-lab --name aks-lab-cluster
```

Verifica la conexión:

```bash
kubectl get nodes
```

Deberías ver el nodo del cluster en estado `Ready`.

## Paso 4: Desplegar NGINX

Aplica el manifiesto de Kubernetes para desplegar NGINX:

```bash
kubectl apply -f k8s/nginx-deployment.yaml
```

Verifica que los pods estén corriendo:

```bash
kubectl get pods
```

Verifica el servicio y obtén la IP externa:

```bash
kubectl get services
```

> **Nota**: La IP externa puede tardar unos minutos en asignarse.

Una vez que tengas la IP externa, puedes acceder a NGINX desde tu navegador.

## Paso 5: Conectar Lens al Cluster

1. Abre Lens
2. Haz clic en el botón **"+"** o **"Add Cluster"**
3. Selecciona **"Sync from kubeconfig"**
4. Lens detectará automáticamente el cluster configurado en `~/.kube/config`
5. Selecciona el cluster `aks-lab-cluster` y haz clic en **"Connect"**

Ahora puedes explorar tu cluster visualmente desde Lens.

## Comandos Útiles

### Ver todos los recursos desplegados

```bash
kubectl get all
```

### Ver logs de los pods de NGINX

```bash
kubectl logs -l app=nginx
```

### Escalar el deployment

```bash
kubectl scale deployment nginx-deployment --replicas=3
```

### Obtener información detallada del cluster

```bash
kubectl cluster-info
```

## Limpieza de Recursos

Para eliminar todos los recursos y evitar costos innecesarios:

### Eliminar la aplicación de Kubernetes

```bash
kubectl delete -f k8s/nginx-deployment.yaml
```

### Destruir la infraestructura con Terraform

```bash
terraform destroy
```

Escribe `yes` cuando se te solicite confirmar la eliminación.

## Personalización

Puedes personalizar el despliegue editando las variables en `variables.tf`:

| Variable | Descripción | Valor por defecto |
|----------|-------------|-------------------|
| `resource_group_name` | Nombre del grupo de recursos | `rg-aks-lab` |
| `location` | Ubicación de Azure | `eastus` |
| `cluster_name` | Nombre del cluster AKS | `aks-lab-cluster` |
| `node_count` | Número de nodos | `1` |
| `vm_size` | Tamaño de VM | `Standard_B2s` |
| `kubernetes_version` | Versión de Kubernetes | `1.28` |

También puedes crear un archivo `terraform.tfvars` para sobrescribir los valores:

```hcl
resource_group_name = "mi-grupo-de-recursos"
location           = "westus2"
node_count         = 2
```

## Solución de Problemas

### Error de autenticación en Azure

```bash
az login --tenant <tu-tenant-id>
```

### kubectl no puede conectarse al cluster

```bash
az aks get-credentials --resource-group rg-aks-lab --name aks-lab-cluster --overwrite-existing
```

### Ver el estado de los pods

```bash
kubectl describe pods
```

## Recursos Adicionales

- [Documentación de AKS](https://docs.microsoft.com/es-es/azure/aks/)
- [Documentación de Terraform para Azure](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Documentación de Kubernetes](https://kubernetes.io/es/docs/home/)
- [Documentación de Lens](https://docs.k8slens.dev/)