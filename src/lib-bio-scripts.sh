# Common bio_scripts utility functions

fasta_to_records() {
  local input_file="$1"
  local sep="${2:-$'\t'}"
  
  local program='
  BEGIN {RS=">"; FS="\n"; ORS="\n"; OFS=""}
  NR==1 {next}
  {$1=$1 sep; print}
  '
  
  awk -v sep="$sep" "$program" "$input_file"
}

print_fasta_record() {
  local header="$1"
  local seq="$2"
  local width="$3"

  printf ">%s\n" "$header"
  for ((i = 0; i < ${#seq}; i += width)); do
    printf "%s\n" "${seq:$i:$width}"
  done
}