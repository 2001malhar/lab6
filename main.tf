provider "google" {
    project = "lab6-492002"  # Replace with your GCP project ID
    region  = "us-east1"
    zone    = "us-east1-b"
}

resource "google_compute_instance" "mlops_vm" {
    name         = "mlops-dev-server"
    machine_type = "e2-medium"
    zone         = "us-east1-b"

    labels = {
        project = "mlops-lab"
        creator = "malhar"
    }

    boot_disk {
        initialize_params {
            image = "ubuntu-os-cloud/ubuntu-2204-lts"
            size  = 15
        }
    }

    network_interface {
        network = "default"
    }
}

resource "google_storage_bucket" "mlops_bucket" {
    name                        = "mlops-artifact-store-mp2026"  # must be globally unique
    location                    = "us-east1"
    force_destroy               = true
    uniform_bucket_level_access = true
}