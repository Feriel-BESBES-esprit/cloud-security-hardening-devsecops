# Epique 3 - Infrastructure as Code (Terraform + Checkov)

## Structure
- `non_compliant/` : etat volontairement non conforme (SG ouvert, IMDSv1, disque non chiffre). **Scan Checkov uniquement, jamais d'apply** (une `precondition` le bloque).
- `compliant/`     : etat corrige, celui qui sera reellement deploye.
- `results/`       : sorties Checkov a citer dans le rapport.

## 1. Scanner l'etat non conforme (doit ECHOUER)
    pip install checkov
    checkov -d non_compliant --framework terraform
    echo $?     # 1 attendu

## 2. Scanner l'etat conforme (doit PASSER)
    checkov -d compliant --framework terraform
    echo $?     # 0 attendu

Pour garder une trace exploitable : ajouter `-o cli -o json --output-file-path results/`.

## 3. Deployer l'etat conforme
    cd compliant
    cp terraform.tfvars.example terraform.tfvars   # renseigner ton IP /32 et ta cle publique
    curl -4 ifconfig.me                            # pour connaitre ton IP publique
    terraform init
    terraform plan -out tfplan
    terraform apply tfplan
    terraform output ssh_command

## 4. Fin du projet
    terraform destroy        # evite la facturation

## Exceptions Checkov documentees
| Check | Ressource | Justification |
|-------|-----------|---------------|
| CKV_AWS_88 | aws_instance.web | IP publique necessaire au lab, acces limite a mon IP par le SG |
| CKV2_AWS_41 | aws_instance.web | Aucun appel API AWS depuis la VM : pas de role (moindre privilege) |
