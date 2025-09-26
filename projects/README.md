# Projects Configuration

This directory contains the Terraform configuration for each team's project. Each subdirectory in this directory represents a separate project.

## Project Configuration

Project configuration is managed via a `project.yaml` file within each project's directory. This allows teams to define their infrastructure (virtual networks, dev box pools, etc.) without modifying the Terraform code directly.

To configure a project, edit the `project.yaml` file.

### Example `project.yaml`

```yaml
project_name: "project-team-a"
network:
  vnet_name: "vnet-team-a"
  vnet_address_space:
    - "10.0.0.0/16"
  subnet_name: "snet-team-a"
  subnet_address_space:
    - "10.0.1.0/24"
  network_connection_name: "nc-team-a"
pools:
  - name: "pool-team-a"
    devbox_definition_name: "dev-box-def"
    local_administrator_enabled: true
  - name: "pool-team-a-large"
    devbox_definition_name: "dev-box-def-large"
    local_administrator_enabled: true
```

## Creating a New Project

To create a new project (e.g., for "team-b"):

1.  Create a new directory: `projects/team-b`
2.  Copy the contents of `projects/team-a` into the new directory.
3.  Modify `projects/team-b/project.yaml` with the desired settings for the new project.
4.  Run `terraform apply` from within the `projects/team-b` directory.