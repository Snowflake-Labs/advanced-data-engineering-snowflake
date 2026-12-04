## Advanced Data Engineering with Snowflake

Welcome! This is the companion repository that goes along with Snowflake's **[Advanced Data Engineering with Snowflake](https://www.coursera.org/learn/advanced-data-engineering-with-snowflake)** course on Coursera.

#### How to use this repo throughout the course

The course is designed to run inside Snowsight. You **fork** this repo, connect your fork once as a **Git workspace** in your Snowflake account, and from that point on every module notebook and Streamlit app is available directly in Snowsight.

Module 1 also uses **Snowflake CLI** to deploy a data pipeline from your terminal, and **GitHub Actions** to automate those deployments, so you'll also work with a local clone of your fork. Fork the repo, then clone your fork:

1. Fork the repo: https://github.com/Snowflake-Labs/advanced-data-engineering-snowflake/fork
2. Clone your fork:

```bash
git clone https://github.com/<your-GitHub-user-name>/advanced-data-engineering-snowflake.git
```

Where `<your-GitHub-user-name>` is replaced by your GitHub user name. Keep your fork **public**, so your Snowflake workspace can connect to it without credentials.

#### How to navigate this repo

Each folder in this repo corresponds to a module in the online course.

* **module-1** – Corresponds to "Module 1: DevOps with Snowflake." Companion notebook: `module_1_devops.ipynb`. Also contains `hamburg_weather/`, the pipeline as a **DCM project**, which the notebook deploys:
  * `hamburg_weather/manifest.yml` – the DCM project manifest, with a `STAGING` target and a `PROD` target.
  * `hamburg_weather/sources/definitions/` – every pipeline object, defined declaratively with `DEFINE`. `{{env}}` selects the staging or production environment.
  * `hamburg_weather/post_deploy.sql` – loads the raw data into an environment after a deployment.
  * `hamburg_weather/main.yml` – the GitHub Actions workflow that plans every pull request and deploys every merge, using OIDC (workload identity federation) to sign in to Snowflake.
  * `hamburg_weather/streamlits/app.py` – the Streamlit in Snowflake app.

* **module-2** – Corresponds to "Module 2: Observability with Snowflake." Companion notebook: `module_2_observability.ipynb`.

* **config.toml** – Snowflake CLI connection used by the GitHub Actions workflow. Don't edit it. Your own local connection goes in `~/.snowflake/config.toml` instead.

* **cleanup.sql** – Removes everything created in the course.

The instructor references the exact folder and file to use throughout the course, so you can follow along.

#### Running a module notebook

1. In Snowsight, open **Projects » Workspaces** and create a workspace from your fork's Git repository URL.
2. Open the `module_X_*.ipynb` for the module you're working through.
3. Click **Connect**, choose a warehouse, and run cells top-to-bottom.

Cells that need a value from you, such as your GitHub username or email address, say so in the text right above them.

#### Prerequisites

* A Snowflake account with `ACCOUNTADMIN`.
* A GitHub account, and a fork of this repo with GitHub Actions enabled.
* Git, installed locally.
* **Snowflake CLI** version 3.17 or later, installed locally, with a connection to your account in `~/.snowflake/config.toml`. See the [Snowflake CLI installation docs](https://docs.snowflake.com/en/developer-guide/snowflake-cli/installation/installation).
* The **Weather Network For Business: Frostbyte** listing from Snowflake Marketplace (formerly Weather Source LLC: frostbyte). The Module 1 notebook gets it for you.

#### Reporting issues or errata

If you encounter technical issues or errata as you complete the course (i.e. typos, missing code, broken links, etc.), please report those issues in the course through Coursera, or [open a new issue in this repository](https://github.com/Snowflake-Labs/advanced-data-engineering-snowflake/issues/new). Ensure the issue contains sufficient detail so that it can be properly addressed.
