/*
 * SPDX-License-Identifier: Apache-2.0
 *
 * 项目初始化与线程链接段 — 收集 REGISTER_INIT / REGISTER_THREAD
 */

SECTION_PROLOGUE(.user_init,,)
{
    __user_init_start = .;
    KEEP(*(.user_init))
    __user_init_end = .;
} GROUP_LINK_IN(ROMABLE_REGION)

SECTION_PROLOGUE(.user_thread,,)
{
    __user_thread_start = .;
    KEEP(*(.user_thread))
    __user_thread_end = .;
} GROUP_LINK_IN(ROMABLE_REGION)
