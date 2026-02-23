# Discord Updater for Linux

UbuntuやDebian系のLinux環境において、Discord（.deb版）のアップデートをコマンド一発で完了させるためのシンプルなシェルスクリプトです。

公式から最新の `.deb` パッケージをダウンロードし、インストール、その後の不要なファイルの削除までを自動化します。

## 特徴 (Features)

- 複雑な手順なしで最新版のDiscordにアップデート可能
- 実行後はダウンロードした一時ファイルを自動で削除
- エイリアス（alias）を設定することで、どこからでもコマンド一つで実行可能

## 動作環境 (Requirements)

- **OS**: Ubuntu, Debian, またはその他の Debian 系 Linux ディストリビューション
- **コマンド**: `wget`, `apt`
- **権限**: `sudo` 権限（インストール時にパスワード入力が求められます）

## セットアップ手順 (Installation)

1. リポジトリをクローンします。

   ```bash
   git clone [https://github.com/あなたのユーザー名/discord-updater.git](https://github.com/あなたのユーザー名/discord-updater.git)
   cd discord-updater
   ```

2. スクリプトに実行権限を付与します。
   ```bash
   chmod +x update_discord.sh
   ```

## 便利な使い方: エイリアスの設定 (Recommended)

毎回スクリプトのパスを指定しなくても実行できるように、シェルの設定ファイル（`.bashrc` や `.zshrc`）にエイリアスを登録することをおすすめします。

1. ご自身の環境に合わせて、設定ファイルを開きます。

   ```bash
   nano ~/.bashrc
   ```

2. ファイルの末尾に以下の行を追記します。（※ `/path/to/` の部分は、実際にスクリプトを配置したディレクトリの絶対パスに書き換えてください）

   ```bash
   alias updiscord='/path/to/discord-updater/update_discord.sh'
   ```

3. 設定を再読み込みして反映させます。
   ```bash
   source ~/.bashrc
   ```

## 実行方法 (Usage)

Discordのアップデートを促すポップアップが出たら、端末（ターミナル）を開いて以下のコマンドを実行します。

エイリアスを設定した場合：

```bash
updiscord
```

直接スクリプトを実行する場合：

```bash
./update_discord.sh
```

実行後、パスワードを求められるのでPCのログインパスワードを入力すると、自動でアップデートが完了します。
（※アップデート完了後、Discordを再起動してください）
