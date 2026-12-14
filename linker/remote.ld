/*
 * SPDX-License-Identifier: Apache-2.0
 *
 * 遥控器协议注册链接段 — 收集 REGISTER_REMOTE
 */

SECTION_PROLOGUE(.remote,,)
{
    __remote_start = .;
    KEEP(*(.remote))
    __remote_end = .;
} GROUP_LINK_IN(ROMABLE_REGION)
