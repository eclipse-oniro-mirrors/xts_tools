#!/bin/bash

# Copyright (C) 2025 Huawei Device Co., Ltd.
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Copy a binary source file to a destination if the source exists.
# If the source file does not exist, skip the copy.
# Always create a .stamp file next to the destination, which is the
# declared output expected by the calling ninja action (no error).
#
# Usage: copy_binary_file.sh <source_file> <dest_file>

set -e

source_file="$1"
dest_file="$2"
stamp_file="$3"

mkdir -p "$(dirname "$dest_file")"
mkdir -p "$(dirname ${stamp_file})"

if [ -f "$source_file" ]; then
  cp -f "$source_file" "$dest_file"
  echo "copied: $source_file -> $dest_file"
else
  echo "source file not found, skip copy: $source_file"
fi

touch "${stamp_file}"
