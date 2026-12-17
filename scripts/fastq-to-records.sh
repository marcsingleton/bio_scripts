#!/usr/bin/env bash

# Parses FASTQ files into delimited records of header, sequence, and quality scores output

# Assumes sequence lines are not wrapped but does allow for blank lines

# Requires AWK

set -e

print_usage() {
  printf "usage: %s [-d <delimiter>] [<file>]\n" "${0##*/}" > /dev/stderr
}

fastq_to_records() {
  local input_file="$1"
  local sep="${2:-$'\t'}"

  program='
  BEGIN {OFS=sep; COUNT=0}
  length($0) > 0 {
    if (COUNT % 4 == 0) {header = substr($0, 2)}
    else if (COUNT % 4 == 1) {seq = $0}
    else if (COUNT % 4 == 3) {scores = $0; print header, seq, scores}
    COUNT = (COUNT + 1) % 4
  }
  '

  awk -v sep="$sep" "$program" "$input_file"
}

# Default args
sep=$'\t' # Output delimiter

# Parse args
while getopts "d:h" opt; do
  case "$opt" in
    d)
      sep="$OPTARG"
      ;;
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

fastq_to_records "$input_file" "$sep"
