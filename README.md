# Microsoft Dev Box Terraform Configuration

This repository contains the Terraform configuration for managing Microsoft Dev Box environments for our organization.

## Directory Structure

*   `platform/`: Contains the Terraform configuration for the central platform resources, managed by the platform team.
*   `projects/`: Contains the Terraform configuration for each team's project, managed by the project leads.
*   `modules/`: Contains reusable Terraform modules.

## Getting Started

1.  **Platform Setup:** The platform team should first apply the Terraform configuration in the `platform` directory to create the dev center and other platform resources.
2.  **Project Setup:** Once the platform is set up, each project lead can apply the Terraform configuration in their respective project directory to create their project and manage their team's dev boxes.
