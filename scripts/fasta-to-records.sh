#!/usr/bin/env bash

# Parses FASTA files into delimited records of header and sequence output

# Requires AWK

set -e

source "$(dirname "$0")/lib-bio-scripts.sh"

print_usage() {
  printf "usage: %s [-d <delimiter>] [<file>]\n" "${0##*/}" > /dev/stderr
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

fasta_to_records "$input_file" "$sep"
