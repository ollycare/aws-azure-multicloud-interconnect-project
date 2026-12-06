Automating the multicloud infrastructure using Terraform
![alt text](image.png)
Important Terraform implementation note
AWS Interconnect – multicloud is a relatively new service. Although the underlying AWS and Azure infrastructure can be deployed using the standard Terraform providers, I have not verified native Terraform resource schemas for creating and pairing the new managed multicloud connection.

Therefore, this implementation automates the foundational infrastructure using Terraform and retains the provider activation and final connection steps through the console.

This avoids introducing unsupported Terraform resources or accidentally deploying a traditional Direct Connect or ExpressRoute circuit instead of the new managed multicloud service.

AWS and Azure document an activation-key exchange as part of the provisioning workflow. 
AWS Interconnect
