import pickle
import requests

def get_aligned_human_orthologs(mouse_genes):
    if not mouse_genes:
        return []
    url = "https://mygene.info/v3/query"
    params = {
        'q': ','.join(mouse_genes),
        'scopes': 'symbol',
        'fields': 'homolog.gene',
        'species': 'mouse'
    }
    mapping_dict = {}
    try:
        res = requests.post(url, data=params)
        res.raise_for_status()
        data = res.json()
        for item in data:
            query_gene = item.get('query')
            if 'homolog' in item:
                if isinstance(item['homolog'], list):
                    for h in item['homolog']:
                        if isinstance(h, dict) and h.get('species') == 9606:
                            mapping_dict[query_gene] = h.get('symbol') or str(h.get('gene'))
                            break
                elif isinstance(item['homolog'], dict):
                    if item['homolog'].get('species') == 9606:
                        mapping_dict[query_gene] = item['homolog'].get('symbol') or str(item['homolog'].get('gene'))
    except Exception as e:
        print(f"Error: {e}. Falling back to uppercase mapping.")
    
    aligned_human_signature = []
    for mgene in mouse_genes:
        hgene = mapping_dict.get(mgene, mgene.upper())
        aligned_human_signature.append(hgene)
    return aligned_human_signature

# Load the trained classifier
pipeline_file = '../../04_classifier_and_conservation/tsa_tst_classifier.pkl'
with open(pipeline_file, 'rb') as f:
    pipeline = pickle.load(f)

murine_genes = pipeline['gene_signature']
active_genes_mouse = pipeline.get('active_genes', [])

print(f"Loaded pipeline with {len(murine_genes)} signature genes and {len(active_genes_mouse)} active genes.")

human_signature = get_aligned_human_orthologs(murine_genes)
human_active = get_aligned_human_orthologs(active_genes_mouse)

print(f"Mapped human signature: {len(human_signature)} genes.")
print(f"Mapped human active: {len(human_active)} genes.")

# Save to text files
with open("human_signature_genes.txt", "w") as f:
    for gene in human_signature:
        f.write(gene + "\n")

with open("human_active_genes.txt", "w") as f:
    for gene in human_active:
        f.write(gene + "\n")

print("Saved human gene lists to txt files.")
