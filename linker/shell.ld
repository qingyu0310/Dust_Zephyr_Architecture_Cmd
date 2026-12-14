/*
 * SPDX-License-Identifier: Apache-2.0
 *
 * Shell 变量与命令链接段 — 收集 .shell_var / .shell_cmd
 */

SECTION_PROLOGUE(.shell_var,,)
{
    __shell_var_start = .;
    KEEP(*(.shell_var))
    __shell_var_end = .;
} GROUP_LINK_IN(ROMABLE_REGION)

SECTION_PROLOGUE(.shell_cmd,,)
{
    __shell_cmd_start = .;
    KEEP(*(.shell_cmd))
    __shell_cmd_end = .;
} GROUP_LINK_IN(ROMABLE_REGION)
