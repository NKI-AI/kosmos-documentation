# kosmos-documentation

This repository contains the documentation for the use of the internal AI for Oncology cluster Kosmos.

## Installation

To install the necessary requirements for building and viewing the documentation, follow these steps:

1. Clone this repository to your local machine:

   ```shell
   git clone https://github.com/NKI-AI/kosmos-documentation.git
   ```

2. Navigate to the cloned repository:

   ```shell
   cd kosmos-documentation
   ```

3. Install the required dependencies using pip:

   ```shell
   pip install -r requirements.txt
   ```

   This will install the `sphinx_book_theme` package, which is used to handle the rendering of the RST files.

## Building the Documentation

Once the requirements are installed, you can build the documentation using Sphinx:

```shell
make docs
```

This first removes the `kosmos` directory of an earlier build and then generates the HTML files there. `make viewdocs` opens them in your browser.

## Publishing the Documentation

A push to GitHub does not change the website. To publish the documentation, run:

```shell
make uploaddocs
```

This builds the documentation and replaces what is on the website. You need ssh access to `docs@aiforoncology.nl` for this. The version number shown on the website is `release` in `docs/conf.py`.

## Viewing the Documentation

Generated documentation can be found at the website https://docs.aiforoncology.nl/kosmos/.
