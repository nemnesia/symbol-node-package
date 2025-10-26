# Symbol Node Package

Symbol Catapult サーバーをビルドして配布可能なパッケージを作成するためのプロジェクトです。

## 概要

このプロジェクトは、Symbol Catapult サーバーとその依存関係をビルドし、Debian パッケージとして配布するためのビルド環境を提供します。

## プロジェクト構造

```
symbol-node-package/
├── _symbol/              # Symbol リポジトリ（サブモジュール）
├── deps/                 # ビルド済み依存関係
├── build/                # ビルド出力ディレクトリ
├── scripts/              # ビルドスクリプト
├── symbol-deb/           # パッケージ構造
└── symbol-catapult.deb   # 生成されたDebianパッケージ
```

## 前提条件

- Ubuntu/Debian Linux 環境
- CMake 3.28 以上
- Ninja Build System
- C++17 コンパイラ
- patchelf
- 必要な開発ツール

## ビルド手順

### 1. リポジトリのクローン

```bash
git clone --recursive https://github.com/nemnesia/symbol-node-package.git
cd symbol-node-package
```

### 2. 依存関係のインストール

```bash
./scripts/installDepsLocal.sh
```

このスクリプトは以下の依存関係をローカルビルドします：

- Boost
- OpenSSL
- MongoDB C++ドライバー
- ZeroMQ
- RocksDB
- Google Test/Benchmark

### 3. Catapult のビルド

```bash
./scripts/buildCatapult.sh
```

### 4. パッケージの作成

```bash
./scripts/moveCatapult.sh    # ファイルの配置とRPATH設定
./scripts/makePackage.sh     # Debianパッケージの作成
```

## スクリプト詳細

### `installDepsLocal.sh`

- 全ての依存関係を`deps/`ディレクトリにビルド・インストール
- 各依存関係のバージョンと設定を管理

### `buildCatapult.sh`

- Symbol Catapult サーバーのビルド
- 適切な CMake 設定で依存関係をリンク
- Ninja を使用した高速ビルド

### `moveCatapult.sh`

- ビルド成果物の配置
- 共有ライブラリの RPATH 設定
- 依存関係の解決確認

### `makePackage.sh`

- Debian パッケージの作成
- メタデータとコントロールファイルの設定

## 成果物

### バイナリファイル

- `catapult.server` - メインサーバー
- `catapult.broker` - ブローカーサービス
- `catapult.recovery` - リカバリツール
- その他のツール群

### インストール先

```
/usr/local/catapult/
├── bin/          # 実行可能ファイル
├── lib/          # Catapultライブラリ
└── deps/         # 依存ライブラリ
```

## 使用方法

### パッケージのインストール

```bash
sudo dpkg -i symbol-catapult.deb
```

### サーバーの起動

```bash
/usr/local/catapult/bin/catapult.server
```

### アドレス生成例

```bash
/usr/local/catapult/bin/catapult.tools.addressgen -h
```

## トラブルシューティング

### 依存関係の確認

```bash
# 依存関係の解決状況を確認
ldd /usr/local/catapult/bin/catapult.server

# RPATHの確認
patchelf --print-rpath /usr/local/catapult/bin/catapult.server
```

### ログの確認

```bash
# サーバーログの確認
tail -f /var/log/catapult/catapult.log
```

## 開発者向け情報

### Symbol バージョン

- ブランチ: `client/catapult/v1.0.3.9`
- コミット: 最新の安定版

### ビルド設定

- リリースビルド（RelWithDebInfo）
- テスト無効化
- 最適化されたパフォーマンス設定

## ライセンス

このプロジェクトは Symbol platform のライセンスに従います。

## 貢献

1. このリポジトリをフォーク
2. フィーチャーブランチを作成
3. 変更をコミット
4. プルリクエストを送信

## サポート

- Issue tracker: GitHub Issues
- ドキュメント: [Symbol Developer Documentation](https://docs.symbol.dev/)
- コミュニティ: [Symbol Discord](https://discord.gg/symbol)
