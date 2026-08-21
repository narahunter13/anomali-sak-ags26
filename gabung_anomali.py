"""
Gabung hasil query anomali SAK AGS26 dari data.xlsx menjadi satu file output.

Penggunaan:
  python gabung_anomali.py
  python gabung_anomali.py -o output.xlsx

data.xlsx harus memiliki sheet:
  - Anomali: kolom Anomali (A1-Q3) dan Keterangan
  - Database: kolom NKS, Kecamatan, Kelurahan, SLS, PPL, PML
  - Sheet1: kolom nks, no_dsrt, namakrt + kolom anomali A1-E3
  - Sheet3: kolom nks, no_dsrt, namakrt + kolom anomali L1-Q3

Output: [YYmmdd]_anomali_SAKAGS26.xlsx
"""

import sys
import argparse
from datetime import datetime

try:
    import pandas as pd
except ImportError:
    print("ERROR: pandas belum terinstall. Jalankan: pip install pandas openpyxl")
    sys.exit(1)

ANOMALI_COLS = [
    'A1','A2','A3',
    'B1','B2','B3',
    'C1','C2','C3','C4','C5','C6','C7','C8','C9','C10',
    'D1','D2','D3',
    'E1','E2','E3',
    'F1','F2','F3',
    'G1','G2','G3',
    'H1','H2','H3',
    'I1','I2','I3',
    'J1','J2','J3',
    'K1','K2','K3',
    'L1','L2','L3',
    'M1','M2','M3',
    'N1','N2','N3',
    'O1','O2','O3',
    'P1','P2','P3',
    'Q1','Q2','Q3',
]

JOIN_KEYS = ['nks', 'no_dsrt', 'namakrt']


def read_sheet(path, sheet_name):
    df = pd.read_excel(path, sheet_name=sheet_name)
    df.columns = df.columns.astype(str).str.strip()
    return df


def main():
    parser = argparse.ArgumentParser(
        description='Gabung hasil query anomali SAK AGS26'
    )
    parser.add_argument('file', nargs='?', default='data.xlsx',
                        help='File Excel input (default: data.xlsx)')
    parser.add_argument('-o', '--output', help='Nama file output')
    args = parser.parse_args()

    # 1. Baca semua sheet
    print("Membaca data.xlsx ...")
    anomali_df = read_sheet(args.file, 'Anomali')
    db_df = read_sheet(args.file, 'Database')
    s1_df = read_sheet(args.file, 'Sheet1')
    try:
        s3_df = read_sheet(args.file, 'Sheet3')
    except ValueError:
        print("  Sheet3 tidak ditemukan, dilewati.")
        s3_df = pd.DataFrame(columns=JOIN_KEYS + [c for c in ANOMALI_COLS if c.startswith(('L','M','N','O','P','Q'))])

    print(f"  Anomali : {len(anomali_df)} baris")
    print(f"  Database: {len(db_df)} baris")
    print(f"  Sheet1  : {len(s1_df)} baris")
    print(f"  Sheet3  : {len(s3_df)} baris")

    # 2. Gabung Sheet1 + Sheet3
    all_anom_cols = [c for c in ANOMALI_COLS if c in s1_df.columns or c in s3_df.columns]

    for col in all_anom_cols:
        if col not in s1_df.columns:
            s1_df[col] = 0
        else:
            s1_df[col] = s1_df[col].fillna(0).astype(int)
        if col not in s3_df.columns:
            s3_df[col] = 0
        else:
            s3_df[col] = s3_df[col].fillna(0).astype(int)

    s1_df[JOIN_KEYS] = s1_df[JOIN_KEYS].apply(lambda x: x.fillna('').astype(str).str.strip())
    s3_df[JOIN_KEYS] = s3_df[JOIN_KEYS].apply(lambda x: x.fillna('').astype(str).str.strip())

    merged = pd.concat([s1_df, s3_df], ignore_index=True)
    print(f"\nGabungan Sheet1+Sheet3: {len(merged)} baris")

    # 3. Melt ke long format
    melted = merged.melt(
        id_vars=JOIN_KEYS,
        value_vars=all_anom_cols,
        var_name='anomali',
        value_name='ada'
    )
    melted = melted[melted['ada'] == 1].drop(columns='ada').reset_index(drop=True)
    print(f"Setelah filter anomali=1: {len(melted)} baris")

    # 4. Gabung dengan Database
    merged['_nks_num'] = merged['nks'].str.extract(r'(\d+)')[0]
    db_df['_nks_num'] = db_df['NKS'].astype(str).str.strip()

    db_cols = ['_nks_num', 'Kecamatan', 'Kelurahan', 'SLS', 'PPL', 'PML']
    db_sub = db_df[db_cols].drop_duplicates(subset='_nks_num')

    merged_db = pd.merge(merged, db_sub, on='_nks_num', how='left')
    merged_db.drop(columns=['_nks_num'], inplace=True)

    # Rename kolom agar konsisten
    merged_db.rename(columns={
        'nks': 'NKS',
        'no_dsrt': 'No DSRT',
        'namakrt': 'Nama KRT',
    }, inplace=True)

    # 5. Melt lagi untuk ambil anomali per baris
    final = merged_db.melt(
        id_vars=['NKS', 'Kecamatan', 'Kelurahan', 'SLS', 'No DSRT', 'Nama KRT', 'PML', 'PPL'],
        value_vars=[c for c in all_anom_cols if c in merged_db.columns],
        var_name='Anomali',
        value_name='ada'
    )
    final = final[final['ada'] == 1].drop(columns='ada').reset_index(drop=True)

    # 6. Gabung dengan Anomali untuk dapat Keterangan
    final = pd.merge(final, anomali_df, on='Anomali', how='left')
    final['Keterangan'] = final['Keterangan'].fillna('')

    # 7. Sort
    final = final.sort_values(['NKS', 'No DSRT', 'Anomali']).reset_index(drop=True)

    # 8. Output
    if args.output:
        output_file = args.output
    else:
        date_str = datetime.now().strftime('%y%m%d')
        output_file = f"{date_str}_anomali_SAKAGS26.xlsx"

    print(f"\nMenyimpan {output_file} ...")
    final.to_excel(output_file, index=False, sheet_name='Sheet1', engine='openpyxl')

    print(f"Selesai! {len(final)} baris")
    print(f"\nRingkasan per anomali:")
    summary = final.groupby('Anomali').size().sort_index()
    for kode, count in summary.items():
        print(f"  {kode}: {count}")

    print(f"\nTotal NKS unik: {final['NKS'].nunique()}")
    print(f"Total KRT unik: {final['Nama KRT'].nunique()}")


if __name__ == '__main__':
    main()
