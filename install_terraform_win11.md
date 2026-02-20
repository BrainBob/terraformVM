# Installing Terraform on Windows 11: A Step-by-Step Guide

This detailed guide will help you install and configure Terraform on your Windows 11 computer. The process is very simple and does not require installing any programs—just download, unzip, and configure one system variable.

---

### Step 1: Downloading Terraform

1.  Open your browser and go to the official Terraform downloads page: [https://developer.hashicorp.com/terraform/downloads](https://developer.hashicorp.com/terraform/downloads).

2.  In the list of operating systems, find **Windows** and make sure the **AMD64** architecture is selected.

3.  Click the **Download** button to download the ZIP archive (e.g., `terraform_1.8.0_windows_amd64.zip`).

### Step 2: Creating a Folder for Terraform

To keep everything organized, let's create a separate folder for the Terraform executable. It is recommended to use a simple path without spaces or non-Latin characters.

1.  Open **File Explorer**.
2.  Navigate to the `C:` drive.
3.  Create a new folder named `Terraform`.

    > The full path to the folder should be `C:\Terraform`.

### Step 3: Unpacking the Archive

Now you need to extract the `terraform.exe` executable from the downloaded archive into the created folder.

1.  Find the downloaded ZIP archive in your **Downloads** folder.
2.  Open the archive. Inside you will see a single file: `terraform.exe`.
3.  Drag or copy this file to the `C:\Terraform` folder you created in the previous step.

### Step 4: Adding Terraform to the System PATH Variable

This is the most important step. It allows you to run the `terraform` command from any location in the command line, not just from the `C:\Terraform` folder.

1.  Click the **Start** button and start typing "**edit the system environment variables**". Select the found item in the Control Panel.

2.  In the "System Properties" window that opens, on the "Advanced" tab, click the **Environment Variables...** button.

3.  In the lower "System variables" block, find and select the **Path** variable, then click the **Edit...** button.

4.  In the "Edit environment variable" window, click **New**.

5.  A new empty line will appear. Enter the path to your Terraform folder: `C:\Terraform`.

6.  Click **OK** in all three open windows to save the changes.

### Step 5: Verifying the Installation

To make sure everything is set up correctly, you need to open a **new** terminal (PowerShell or Command Prompt) and run a command.

1.  Click **Start**, type `PowerShell`, and open the application.

    > **Important**: If you already had a terminal open before Step 4, close it and open a new one for it to pick up the new system variables.

2.  Enter the following command and press Enter:

    ```powershell
    terraform --version
    ```

3.  If everything is done correctly, you will see the version of the installed Terraform, for example:

    ```
    Terraform v1.8.0
    on windows_amd64
    ```

**Congratulations! Terraform is successfully installed and ready to use on your Windows 11.**


---

### Next Steps

Now you can create your own Terraform projects. Simply create a new folder, and inside it, create files with the `.tf` extension (e.g., `main.tf`) and run the `terraform init`, `terraform plan`, and `terraform apply` commands directly in that folder via PowerShell.
