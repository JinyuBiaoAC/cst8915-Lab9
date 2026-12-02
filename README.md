# cst8915-Lab9

# Explanation for local deployment approach

Due to the regional and VM quota restrictions on my Azure for Students subscription, I continued using local Kubernetes on Docker Desktop for Lab 9, with the professor's permission to use an alternative deployment approach.

The Build, Test, and Release jobs were successfully completed through GitHub Actions for all six services.

For the deployment stage, I created a PowerShell script called deploy-local.ps1. The script checks the GitHub Actions results and automatically performs a Kubernetes rolling restart only if the Build, Test, and Release jobs are successful. It also verifies the rollout status of each deployment.

All six services were successfully deployed to my local Kubernetes cluster.

The original AKS Deploy job was intentionally skipped because the deployment stage was completed using the local PowerShell script instead.

# Screenshots of the deployment evidence

## Deployment of 6 services

<img width="637" height="442" alt="Screenshot 2026-12-02 154210" src="https://github.com/user-attachments/assets/ffbb6dc6-8a9f-4f39-8860-c8b6e1b95030" />
<img width="571" height="424" alt="Screenshot 2026-12-02 154220" src="https://github.com/user-attachments/assets/a7c6c66a-68dd-487b-b2ac-9a9431ba292c" />

## Final Kubernetes Deployment

<img width="682" height="131" alt="Screenshot 2026-12-02 154329" src="https://github.com/user-attachments/assets/c5c2ccc1-68c4-49ec-9f57-ab09a966183c" />

# Links to the 6 services forks

https://github.com/JinyuBiaoAC/store-front-L8

https://github.com/JinyuBiaoAC/store-admin-L8

https://github.com/JinyuBiaoAC/order-service-L8

https://github.com/JinyuBiaoAC/product-service-L8

https://github.com/JinyuBiaoAC/makeline-service-L8

https://github.com/JinyuBiaoAC/ai-service-L8


