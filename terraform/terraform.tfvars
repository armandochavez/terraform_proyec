location = "East US 2"
tags = {
  Environment = "Desarrollo"
  Department  = "TI"
  Clase       = "DMC"
  Project = "ProyectoFinalIAC"
  Name = "Achavez"
}
// RESOURCE GROUP 01-------------------------------
rg_01_name = "rg-achavez-dev-eastus2-001"

// Environments(cae)
cae_01_name             = "cae-achavez-dev-eastus2-001"
cae_01_workload_profile = "Consumption"

// Container Apps(ca)
aca_01_name = "ca-achavez-dev-eastus2-001"

//identity 

identity_01_name = "id-achavez-dev-eastus2-001"

//Keyvault

kv_01_name             = "kvachavezdeveastus2001"
kv_pep_aca_01_name     = "pep-achavez-dev-eastus2-001"
kv_pep_aca_01_name_nic = "pep-achavez-dev-eastus2-001-nic"


