import json
from pathlib import Path
from urllib.request import urlopen, urlretrieve


def get_alphafold_metadata(uniprot_id: str):
    """
    Query AlphaFold DB for prediction metadata.
    """
    uniprot_id = uniprot_id.upper()
    api_url = f"https://alphafold.ebi.ac.uk/api/prediction/{uniprot_id}"

    with urlopen(api_url) as response:
        data = json.load(response)

    if not data:
        raise ValueError(f"No AlphaFold DB entry found for {uniprot_id}")

    return data[0]


def download_file(url: str, output_dir: Path) -> Path:
    """
    Download one file and return the local path.
    """
    filename = Path(url).name
    output_file = output_dir / filename

    print(f"Downloading: {url}")
    print(f"Saving to:   {output_file}")

    urlretrieve(url, output_file)

    return output_file


def download_alphafold_data(
    uniprot_id: str,
    output_dir: str = "data"
):
    """
    Download AlphaFold structure and PAE data for a UniProt accession.
    """

    metadata = get_alphafold_metadata(uniprot_id)

    output_dir = Path(output_dir)
    output_dir.mkdir(parents=True, exist_ok=True)

    print(f"\nUniProt ID: {uniprot_id}")
    print(f"AlphaFold version: {metadata.get('latestVersion')}\n")

    pdb_file = download_file(
        metadata["pdbUrl"],
        output_dir
    )

    pae_file = download_file(
        metadata["paeDocUrl"],
        output_dir
    )

    print("\nDownload complete.")

    return {
        "pdb": pdb_file,
        "pae": pae_file,
        "metadata": metadata
    }


if __name__ == "__main__":
    download_alphafold_data("Q9Y223")
