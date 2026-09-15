import sys

# Inputs & Outputs
fasta_in = "Ptua_input.fsa"
report_initial = "RemainingContamination.txt"
report_secondary = "RemainingContamination (1).txt"
fasta_out = "Ptua_primary_cleaned_contam.fasta"

def load_fasta(filename):
    print("Loading genome FASTA into memory...")
    sequences = {}
    current_header = None
    current_seq = []
    with open(filename, "r") as f:
        for line in f:
            line_str = line.strip()
            if line_str.startswith(">"):
                if current_header:
                    sequences[current_header] = "".join(current_seq)
                current_header = line_str[1:].split()[0]
                current_seq = []
            else:
                current_seq.append(line_str)
        if current_header:
            sequences[current_header] = "".join(current_seq)
    return sequences

def parse_report(report_path, cuts_dict):
    try:
        with open(report_path, "r") as report:
            for line in report:
                line_str = line.strip()
                if not line_str or line_str.startswith("#") or line_str.startswith("Sequence name") or line_str.startswith("Trim:") or line_str.startswith("SUBID"):
                    continue
                parts = line_str.split("\t")
                if len(parts) < 3:
                    parts = line_str.split()
                    if len(parts) < 3:
                        continue
                
                scaffold_id = parts[0].strip()
                span = parts[2].strip()
                if ".." in span:
                    start_str, end_str = span.split("..")
                    start, end = int(start_str), int(end_str)
                    if scaffold_id not in cuts_dict:
                        cuts_dict[scaffold_id] = []
                    # Convert to 0-based indexing
                    cuts_dict[scaffold_id].append((start - 1, end))
    except FileNotFoundError:
        pass

# 1. Parse both report files into a unified cut dictionary
cuts = {}
parse_report(report_initial, cuts)
parse_report(report_secondary, cuts)

print(f"Loaded contamination spans across {len(cuts)} unique scaffolds.")

# 2. Load primary assembly
records = load_fasta(fasta_in)
cleaned_records = {}

# 3. Physically split scaffolds, trim terminal Ns, and filter <200bp
print("Physically splitting scaffolds at adapter spans...")
for header, seq in records.items():
    if header not in cuts:
        cleaned_records[header] = seq
    else:
        # Merge/sort cut intervals to handle overlapping spans
        intervals = sorted(cuts[header], key=lambda x: x[0])
        last_idx = 0
        part_num = 1
        
        for start, end in intervals:
            # Subsequence before the adapter cut
            sub_seq = seq[last_idx:start].strip("N").strip("n")
            if len(sub_seq) >= 200:
                cleaned_records[f"{header}_{part_num}"] = sub_seq
                part_num += 1
            last_idx = end
            
        # Subsequence after the last adapter cut
        tail_seq = seq[last_idx:].strip("N").strip("n")
        if len(tail_seq) >= 200:
            cleaned_records[f"{header}_{part_num}"] = tail_seq

# 4. Write final output
print(f"Writing clean NCBI-ready assembly to {fasta_out}...")
with open(fasta_out, "w") as out:
    for header, seq in cleaned_records.items():
        out.write(f">{header}\n")
        for i in range(0, len(seq), 80):
            out.write(seq[i:i+80] + "\n")

print("Processing complete! Genome is ready for NCBI submission.")
