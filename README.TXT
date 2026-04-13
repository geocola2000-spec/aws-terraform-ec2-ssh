🚀 AWS Cloud Playground – SSH Instance
Questo progetto è nato come ambiente di laboratorio per fare pratica con AWS, Terraform e Linux in modo concreto.
L’idea è semplice: creare rapidamente un’infrastruttura riutilizzabile per test, esercizi e piccoli esperimenti cloud.


🏗️ Architettura

L’infrastruttura include:

VPC con CIDR configurabile
Subnet pubblica e privata
Internet Gateway
Route tables configurate
Istanza EC2 (t3.micro) accessibile via SSH
Struttura estendibile (es. Load Balancer, Auto Scaling, ecc.)

🔐 Gestione delle chiavi SSH

Terraform si occupa automaticamente della gestione delle chiavi:
🔑 Generazione chiave RSA 4096 bit
☁️ Registrazione della chiave pubblica su AWS
💾 Salvataggio locale della chiave privata (chiave-terraform.pem)
⚠️ Il file .pem è escluso dal versionamento tramite .gitignore.


⚙️ Come usarlo:

1. Clona il repository
git clone https://github.com/tuo-repo
cd NOME_REPO


2. Configura le variabili
Nel repository trovi:
terraform.tfvars.
Poi modifica i valori (regione, instance type, ecc.).


3. Deploy
terraform init
terraform apply
Al termine otterrai l’IP pubblico dell’istanza.


4. Connessione SSH
chmod 400 chiave-terraform.pem
ssh -i "chiave-terraform.pem" ec2-user@<IP_PUBBLICO>


🧹 Cleanup
Per eliminare tutte le risorse ed evitare costi:
terraform destroy


📌 Cosa dimostra questo progetto
✅ Utilizzo pratico di Terraform
🌐 Networking base su AWS (VPC, subnet, routing)
⚙️ Provisioning automatizzato
🔐 Gestione sicura delle chiavi SSH
🧠 Approccio Infrastructure as Code
