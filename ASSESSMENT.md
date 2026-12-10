# DevOps Engineer Take-Home

## Task 1 — Version control integration

- **Project:** Existing Go clinic-booking API with a PostgreSQL relational database.
- **Repository:** GitHub remote `xMurungi/clinic-booking` (`origin`).
- **What exists / changed:** The supplied repository contains the Go clinic-booking API and PostgreSQL schema/migrations. During cleanup, the API configuration was corrected to use the configured HTTP address, redundant/unreachable error-handling code was removed, the migration filename was made consistent, and Go module dependencies were tidied. This was all done under a new branch called `main-azure` to prevent interference with the previous version.
- **Approach:** The code was already built and the changes made were to enable to run appropriately in a cloud environment vm and removing redundant code
- **Commits and remote evidence:** `main` points to the GitHub repository. The git history of the initial set up is in the main and develop branch
- **Challenges:** I faced challenges in implementing the core logic of the application and knowing how to implement double booking prevention and db locking to prevent overwrites and concurrent edits that will loose data or deadlock the db
- **AI use:** AI reviewed the existing repository and helped identify and address code/configuration issues like the http port address and redundant code
- **Time spent:** 1 day

## Task 2 — Containerization with Docker

- **What exists / changed:** The Dockerfile uses a multi-stage build and a distroless, non-root runtime. Compose defines PostgreSQL and the API, binds their host ports to loopback, and waits for PostgreSQL health before starting the API. The README has local run instructions.
- **Approach:** [Explain the build stages, runtime image, ports, and service dependency in my own words.]
- **Verification/evidence:** `docker compose config` was checked earlier and passed.
- **Challenges:** Getting the appropriate modern setup to runa a safe Go container that is secure and non root was quite a challenge but I was able to tackle it by researching on peoples configs and tutorials plus AI verification. I also had issues with the compatibilty as I used a different version in the language setup than in the Docker file and it failed terribly but I was able to resolve it and make it match whats already there.
- **AI use:** AI helped review the Docker and Compose setup and suggest boilerplate plus fix the issues I faced like version compatibilty, multi-stage building errors and running a non-root container without going the way of creating a user and assigning it to the container
- **Time spent:** 5 hours

## Task 3 — Cloud VM

- **Cloud/region:** Azure, `southafricanorth`.
- **Planned configuration:** Linux VM, SSH key authentication, static public IP, SSH restricted to my client IPv4 `/32`, HTTP allowed for the required landing page, and Nginx configured by cloud-init.
- **What exists / changed:** Terraform and cloud-init define and create on apply the Azure VM, VNet/subnet, NSG, static public IP, SSH-key access, and Nginx landing page. SSH ingress is limited to my configured client IPv4 `/32`; HTTP port 80 is allowed publicly for the assessment.
- **Approach:** The VM provisioned is managed by azure and most of the setup is done by them and all I had to do was set up the networking, forewall and landing page. I did this by doing research on setting it up via the docs and was able to get a deeper understanding of the difficult parts by consulting AI to break it down for me and make the set-up easier and straight-froward. It was easy to do as I just thought of it as running my code on another computer somewhere but with some strict restrictions
- **Verification/evidence:** There was successful provisioning, add the public IP, SSH verification command/result, and HTTP landing-page result.
- **Challenges:** The first apply failed to create the VM because Azure reported the pinned Ubuntu image version unavailable. This was due to relying on AI for that image instead of checking the docs for the latest ones. I was able to rectofy this by doing some research and getting the appropriate one for my project to run successfully. After resolving this I was able to get the final tf state I wanted for my azure rg setup for this assessment
- **AI use:** AI helped draft/review Terraform and cloud-init boilerplate and interpret the Azure image lookup error. It also broke down networking, firewall and ssh concepts I struggled with while setting it up. This made my approach to the problem easy and straightforward
- **Time spent:** 2 hours

## Task 4 — Cloud storage

- **What exists / changed:** I uploaded a file into an azure blob storage using the azure portal by clicking through as it was much faster
- **Approach:** I started the storage account creation process, selected the clinic-booking rg and created a name for the blob container. I chose the primary workload as a general purpose one. The region is southafricanorth as its closest to Kenya and follows what items in the rg of this proj are located. I selected the performance as standard and left the Redundacy field as default(Geo-redundant storage (GRS)) then i hit review and create. Then after making the storage account i create a container itself in the account.
- **Verification/evidence:** i click in the ui the upload button that allows me to upload any doc or file of my choice. i add an image of the clouds as my submission
- **Challenges:** The challenges were quite few and were only with the storage configuration settings which i was able to get through by reading more of the description
- **AI use:** I did not use AI for this as I am familiar with making this
- **Time spent:** 10 mins

## Task 5 — Infrastructure as code

- **What exists:** The Terraform files define the projects; resource group, VNet/subnet, NSG and rules, static public IP, NIC, Linux VM, ACR, and scoped identities/role assignments. The apply created the resource group, network resources, public IP, ACR, GitHub VM deployment role definition, and GitHub ACR-push role assignment.
- **What I did / approach:** I created the tf boilerplate files with AI and added various configurations and specifications required by the proj. I added the vnet, nsg and rules, static public ip and role assignments to the files to meet the security and networking requiremtns for the container to run safely and securely as one would need it in a production environment. The network segmentation by the vnet also allows for easy isolation of the container and db from other resources i might add to the rg that i would like to exclude from reaching the container. Least privilege access here is given to the proj to limit people who can access it and alter or tamper with it making it secure and safe
- **Verification/evidence:** `terraform fmt -check`, `terraform validate`, `terraform plan` and `terraform apply` all returned successful messages and `terraform apply` made the actual changes to my cloud and created the resources required for the pipeline to push the image into the acr, download it into the vm and run it as the project needs
- **Challenges:** VM creation failed because Azure reported the pinned Ubuntu image version unavailable. After further research I got the right image and updated it
- **AI use:** AI drafted/reviewed Terraform boilerplate and helped interpret plan/apply output that would make the actual changes to my cloud. AI also helped debug the terraform validate, plan and apply errors where i got things wrong like using hyphens in naming the acr instead of just plain words
- **Time spent:** 1 day

## Task 6 — CI/CD with cloud integration

- **What exists:** The existing Render workflow is retained as I had deployed it there earlier. A separate Azure workflow is configured for CI and deployment from `main-azure`, using GitHub OIDC, ACR for the container image, and Azure VM Run Command to deploy. The Entra federated credential was created for `repo:xMurungi/clinic-booking:ref:refs/heads/main-azure`; Terraform's ACR push assignment was created for the service principal to authenticate to azure
- **What I did / approach:** I created credentials to allow github actions to push changes to my azure cloud automatically on every commit to       `main-azure` I used OIDC to give permissions to the branch 
- **Verification/evidence:** The github actions automated run, run successfully and deploy the app to the cloud as required. The tests in the run catch failed or a bugggy container by checking if its running at the /health endpoint. If its not okay it fails and alerts me and I check what the error might be and resolve it
- **Challenges:** I had an issue in getting the secrets from githubs repository variables and secrets. i had an assumption that it will just load them from secrets and left out the variables. this caused the initial runs to fail.
- **AI use:** AI reviewed the Azure workflow and OIDC/RBAC configuration and I consulted with it on how variables and secretsinjection to a gh action run work. It helped unblock me from tasks that would have taken hours of tutorials and googling
- **Time spent:** 30 mins

## Task 7 — Site reliability engineering

- **What exists:** The API exposes `/metrics` with HTTP request count/duration plus Go and process metrics. Prometheus is configured to scrape `api:8080` over the private Compose network. Alert rules cover scrape availability, elevated 5xx rate, and high p95 latency. Grafana has a provisioned Prometheus datasource. Prometheus and Grafana ports bind to VM loopback for SSH-tunnel access. Nginx returns 404 for public `/metrics` requests so the metrics endpoint is not publicly exposed thus securing sensitive web app metrics.
- **What I did / approach:** Why I added request and process metrics; how Prometheus reaches `api:8080`; why `/metrics` is internal while `/healthz` is public; what each alert is intended to detect; and how I would inspect the data in Grafana. The Alert settings explain: API scrape failure for 1 minute; 5xx rate over 5% with a minimum traffic floor for 5 minutes; p95 latency over 1 second with the same traffic floor for 10 minutes.
- **Verification:** I queried `http://127.0.0.1:8081/metrics` on the VM. It returned `http_requests_total` series for HTTP status codes 200, 301, 404, and 405, `go_goroutines 11`, and `process_resident_memory_bytes 1.417216e+07` at the time of the check. Public `/metrics` is intentionally blocked by Nginx.
- **Verification** Confirm Prometheus is ready; confirm the `clinic-api` target is `UP`; confirm the alert rules loaded; inspect alert states; open Grafana and query a metric. Add the command/UI evidence or a redacted screenshot after these checks. Do not claim these checks passed until I have run them.
- **Challenges/limitations** There is no Alertmanager/notification receiver, so Prometheus can show alert states but does not send notifications. Prometheus, Grafana, the API, and PostgreSQL share one VM, creating a single point of failure for both the service and its monitoring. There is no direct PostgreSQL exporter/metric collection. Prometheus data retention is configured for 7 days which means data will be lost after the 7 days
- **AI use:** AI helped add the API metrics endpoint and drafted Prometheus, alert-rule, Grafana datasource, and cloud-init/Compose boilerplate. 
- **Time spent:** 2 days
- **Status:** The VM is deployed and the API `/metrics` endpoint has been tested internally. Prometheus target health, loaded alert rules/states, and Grafana querying still need verification before I describe them as confirmed.
