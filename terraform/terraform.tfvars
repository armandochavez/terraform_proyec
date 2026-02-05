location = "East US 2"
tags = {
  Environment = "Desarrollo"
  Department  = "TI"
  Clase       = "DMC"
  Project = "ProyectoFinalIAC"
  Name = "Achavez"
}
// RESOURCE GROUP 01-------------------------------
rg_01_name = "resog-achavez-dev-eastus2-001"

// Environments(cae)
cae_01_name    = "aca-env-chavez-dev"
cae_01_rg_name = "rg-cicd-terraform-app-chavez"
cae_01_workload_profile = "Consumption"

// Container Apps(ca)
aca_01_name = "ca-python-dev-eastus2-002"

//identity 

identity_01_name = "id-achavez-dev-eastus2-001"



