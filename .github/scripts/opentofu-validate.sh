#!/bin/bash
set -e

echo "Validating $PWD"
tofu init -backend=false -input=false
tofu validate
