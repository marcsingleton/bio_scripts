#!/usr/bin/env bash

# Converts FASTQ to FASTA

# Assumes sequence lines are not wrapped but does allow for blank lines

# Requires AWK

set -e

print_usage() {
  printf "usage: %s [<file>]\n" "${0##*/}" > /dev/stderr
}

fastq_to_fasta() {
  local input_file="$1"

  program='
  BEGIN {COUNT=0}
  length($0) > 0 {
    if (COUNT % 4 == 0) {header = substr($0, 2)}
    else if (COUNT % 4 == 1) {seq = $0}
    else if (COUNT % 4 == 3) {print ">" header "\n" seq}
    COUNT = (COUNT + 1) % 4
  }
  '

  awk "$program" "$input_file"
}

# Parse args
while getopts "h" opt; do
  case "$opt" in
    h | *)
      print_usage
      exit 1
      ;;
  esac
done
shift $((OPTIND - 1)) # Shift to get the file argument

# Validate args
if [ $# -eq 0 ]; then
  input_file="/dev/stdin" # Read from STDIN if no file is provided
elif [ $# -eq 1 ]; then
  input_file="$1"
else
  printf "%s: More than one input file provided.\n" "${0##*/}" > /dev/stderr
  exit 1
fi

fastq_to_fasta "$input_file"
