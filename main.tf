data "google_compute_network" "existing_vpc" {
  name    = var.vpc_name
  project = var.project_id
}

data "google_compute_subnetwork" "existing_subnet" {
  project = var.project_id
  region  = var.region
  name    = var.subnet_name
}

resource "google_storage_bucket" "static-site" {
  count = 2
  name                     = "${var.bucket_name}-${count.index + 1}"
  location                 = var.location
  project                  = var.project_id
  public_access_prevention = "enforced"
  versioning {
    enabled = true
  }
}

resource "google_compute_instance" "default" {
  for_each     = var.vm_config
  name         = each.value.name
  machine_type = var.machine_type
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = each.value.image
      size  = each.value.disk_size
    }
  }

  network_interface {
    subnetwork = data.google_compute_subnetwork.existing_subnet.id
  }
}

resource "google_sql_database_instance" "imported" {
  name             = "hamzasql"
  region           = "us-central1"
  database_version = "MYSQL_8_0"
  settings {
    tier    = "db-custom-8-32768"
  }
}

import {
  id = "projects/seventh-dryad-467217-n4/instances/hamzasql"
  to = google_sql_database_instance.imported
}