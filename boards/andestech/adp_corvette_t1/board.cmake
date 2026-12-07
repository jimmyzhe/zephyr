# SPDX-License-Identifier: Apache-2.0

board_runner_args(andes-iceman "--no-reset-vector")

include(${ZEPHYR_BASE}/boards/common/andes-iceman.board.cmake)
