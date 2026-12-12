# Copyright (c) Omar Boukli-Hacene. All rights reserved.
# Distributed under an MIT-style license that can be
# found in the LICENSE file.

# SPDX-License-Identifier: MIT

# https://github.com/oboukli/misc-problem-solutions

vcpkg_from_github(
  OUT_SOURCE_PATH SOURCE_PATH
  REPO oboukli/misc-problem-solutions
  REF v0.1.0
  SHA512 9e3a145036c9824fc2604f82a4dea9522de16b23d1e8ceefee9d91ee619fb1bbcd1a2990396f624fdbb0a7c19d73c4de4d0ddb0150020a0da5ebd5844b657cd5
  HEAD_REF main
)

vcpkg_cmake_configure(
  SOURCE_PATH "${SOURCE_PATH}"
)

cmake_path(
  APPEND
  SOURCE_PATH
    "LICENSE"
  OUTPUT_VARIABLE license_file_path
)
vcpkg_install_copyright(
  FILE_LIST "${license_file_path}"
)

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(
  PACKAGE_NAME ForFunDsa
  CONFIG_PATH "lib/cmake/ForFunDsa"
)
