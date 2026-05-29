#!/bin/bash
for datoteka in ~/old_dir/*; do
	mv "$datoteka" ~/new_dir/
	echo "Datoteka $(basename "$datoteka") premjestena"
	sleep 1
done
