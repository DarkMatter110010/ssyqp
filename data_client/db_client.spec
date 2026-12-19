# -*- mode: python ; coding: utf-8 -*-
#
# PyInstaller 打包配置（单文件 exe）
# 在 data_client 目录下执行：
#   .venv\Scripts\pyinstaller.exe db_client.spec --noconfirm
# 生成的 dist\db_client.exe 同目录可放一份 settings.ini（优先读取），
# 不放时使用打包内置的 settings.ini。

a = Analysis(
    ['db_client.py'],
    pathex=['.'],
    binaries=[],
    datas=[('settings.ini', '.')],
    hiddenimports=[],
    hookspath=[],
    hooksconfig={},
    runtime_hooks=[],
    excludes=['tkinter', 'matplotlib', 'numpy', 'pandas'],
    noarchive=False,
)

pyz = PYZ(a.pure)

exe = EXE(
    pyz,
    a.scripts,
    a.binaries,
    a.datas,
    [],
    name='db_client',
    debug=False,
    bootloader_ignore_signals=False,
    strip=False,
    upx=False,
    runtime_tmpdir=None,
    console=False,
    disable_windowed_traceback=False,
    argv_emulation=False,
    target_arch=None,
    codesign_identity=None,
    entitlements_file=None,
)
